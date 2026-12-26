# Helper module: nạp lớp C# JwwParser (Jw_cad v700) cho các script PowerShell
# Đã kiểm chứng parse 25/25 file .jww/.BAK trong Practice với 0 lỗi.

$script:JwwParserCs = @'
using System;
using System.IO;
using System.Text;
using System.Collections.Generic;
using System.Linq;

public class JwwEntity {
    public string Type;
    public uint Group;
    public byte PenStyle;
    public ushort PenColor;
    public ushort PenWidth;
    public ushort Layer;
    public ushort GLayer;
    public ushort Flag;
    public double X1, Y1, X2, Y2, R, StartRad, ArcRad;
    public int IntVal;
    public string Text;
    public string Font;
    public int BlockNum;
}

public class JwwFile {
    public string Name;
    public int Version;
    public List<JwwEntity> Entities = new List<JwwEntity>();
    public List<string> BlockNames = new List<string>();
    public int ParseErrors;
    public string StopReason;
}

public class JwwParser {
    static Encoding SJIS = Encoding.GetEncoding(932);
    byte[] data;
    int pos;
    int ver;
    int nextId = 1;
    Dictionary<int, string> classMap = new Dictionary<int, string>();

    public JwwParser(byte[] b) { data = b; pos = 0; }

    byte ReadByte() { return data[pos++]; }
    ushort ReadU16() { ushort v = BitConverter.ToUInt16(data, pos); pos += 2; return v; }
    uint ReadU32() { uint v = BitConverter.ToUInt32(data, pos); pos += 4; return v; }
    int ReadI32() { int v = BitConverter.ToInt32(data, pos); pos += 4; return v; }
    double ReadDbl() { double v = BitConverter.ToDouble(data, pos); pos += 8; return v; }

    string ReadCString() {
        int len = ReadByte();
        if (len == 0xFF) {
            ushort w = ReadU16();
            if (w == 0xFFFE) {
                int ulen = ReadByte();
                if (ulen == 0xFF) ulen = ReadU16();
                string s = Encoding.Unicode.GetString(data, pos, ulen * 2);
                pos += ulen * 2;
                return s;
            } else if (w == 0xFFFF) {
                len = (int)ReadU32();
            } else {
                len = w;
            }
        }
        if (len == 0) return "";
        string res = SJIS.GetString(data, pos, len);
        pos += len;
        return res;
    }

    JwwEntity ReadBase(string type) {
        JwwEntity e = new JwwEntity();
        e.Type = type;
        e.Group = ReadU32();
        e.PenStyle = ReadByte();
        e.PenColor = ReadU16();
        if (ver >= 351) e.PenWidth = ReadU16();
        e.Layer = ReadU16();
        e.GLayer = ReadU16();
        e.Flag = ReadU16();
        return e;
    }

    void ReadSenBody(JwwEntity e) {
        e.X1 = ReadDbl(); e.Y1 = ReadDbl(); e.X2 = ReadDbl(); e.Y2 = ReadDbl();
    }
    void ReadEnkoBody(JwwEntity e) {
        e.X1 = ReadDbl(); e.Y1 = ReadDbl(); e.R = ReadDbl();
        e.StartRad = ReadDbl(); e.ArcRad = ReadDbl();
        ReadDbl(); ReadDbl();
        e.IntVal = ReadI32();
    }
    void ReadTenBody(JwwEntity e) {
        e.X1 = ReadDbl(); e.Y1 = ReadDbl(); e.IntVal = ReadI32();
        if (e.PenStyle == 100) { ReadI32(); ReadDbl(); ReadDbl(); }
    }
    void ReadMojiBody(JwwEntity e) {
        e.X1 = ReadDbl(); e.Y1 = ReadDbl(); e.X2 = ReadDbl(); e.Y2 = ReadDbl();
        e.IntVal = ReadI32();
        ReadDbl(); ReadDbl(); ReadDbl(); ReadDbl();
        e.Font = ReadCString();
        e.Text = ReadCString();
    }
    void ReadSolidBody(JwwEntity e) {
        e.X1 = ReadDbl(); e.Y1 = ReadDbl(); e.X2 = ReadDbl(); e.Y2 = ReadDbl();
        ReadDbl(); ReadDbl(); ReadDbl(); ReadDbl();
        if (e.PenColor == 10) e.IntVal = ReadI32();
    }
    void ReadBlockBody(JwwEntity e) {
        e.X1 = ReadDbl(); e.Y1 = ReadDbl();
        ReadDbl(); ReadDbl(); ReadDbl();
        e.BlockNum = ReadI32();
    }
    void ReadSunpouBody(JwwEntity e) {
        ReadSenBody(ReadBase("SunpouSen"));
        JwwEntity m = ReadBase("SunpouMoji");
        ReadMojiBody(m);
        e.Text = m.Text; e.X1 = m.X1; e.Y1 = m.Y1;
        if (ver >= 420) {
            ReadU16(); // m_bSxfMode
            for (int k = 0; k < 2; k++) ReadSenBody(ReadBase("SunpouSenAux"));
            for (int k = 0; k < 4; k++) ReadTenBody(ReadBase("SunpouTen"));
        }
    }

    int FindFirstDataList() {
        string[] names = new string[] { "CDataBlock", "CDataMoji", "CDataSen", "CDataEnko", "CDataTen", "CDataSolid", "CDataSunpou" };
        for (int i = 0; i < data.Length - 20; i++) {
            if (data[i] == 0xFF && data[i + 1] == 0xFF) {
                ushort nlen = BitConverter.ToUInt16(data, i + 4);
                if (nlen >= 8 && nlen <= 12 && i + 6 + nlen < data.Length) {
                    string s = Encoding.ASCII.GetString(data, i + 6, nlen);
                    if (names.Contains(s)) return i;
                }
            }
        }
        return -1;
    }

    public static List<string> ExtractBlockNames(byte[] bytes) {
        var names = new List<string>();
        string ascii = Encoding.ASCII.GetString(bytes);
        if (ascii.IndexOf("CDataList") < 0) return names;
        int p = 0;
        while ((p = ascii.IndexOf("@@SfigorgFlag@@", p)) >= 0) {
            int endPos = p + 16;
            string found = "";
            for (int start = p - 1; start >= Math.Max(0, p - 64); start--) {
                if (start + 1 + bytes[start] == endPos) {
                    found = SJIS.GetString(bytes, start + 1, p - (start + 1));
                    break;
                }
            }
            names.Add(found);
            p += 15;
        }
        return names;
    }

    public JwwFile Parse(string name) {
        JwwFile jf = new JwwFile { Name = name, Version = BitConverter.ToInt32(data, 8) };
        ver = jf.Version;
        int first = FindFirstDataList();
        if (first < 0) { jf.StopReason = "No CData marker found"; return jf; }
        pos = first - 4;
        uint count = ReadU32();
        if (count > 500000 || count == 0) { pos = first - 2; count = ReadU16(); }
        nextId = 1;
        for (uint i = 0; i < count; i++) {
            if (pos + 2 > data.Length) { jf.StopReason = "EOF at " + i; break; }
            ushort tag = BitConverter.ToUInt16(data, pos);
            string cname;
            if (tag == 0xFFFF) {
                pos += 2; ReadU16(); ushort nlen = ReadU16();
                cname = Encoding.ASCII.GetString(data, pos, nlen);
                pos += nlen;
                classMap[nextId++] = cname;
            } else if ((tag & 0x8000) != 0) {
                pos += 2;
                if (!classMap.TryGetValue(tag & 0x7FFF, out cname)) {
                    jf.StopReason = "Unknown tag 0x" + tag.ToString("X4") + " at i=" + i;
                    jf.ParseErrors++; break;
                }
            } else {
                jf.StopReason = "Unexpected tag 0x" + tag.ToString("X4") + " at i=" + i;
                jf.ParseErrors++; break;
            }
            nextId++;
            JwwEntity e = ReadBase(cname);
            if (cname == "CDataSen") ReadSenBody(e);
            else if (cname == "CDataEnko") ReadEnkoBody(e);
            else if (cname == "CDataTen") ReadTenBody(e);
            else if (cname == "CDataMoji") ReadMojiBody(e);
            else if (cname == "CDataSolid") ReadSolidBody(e);
            else if (cname == "CDataBlock") ReadBlockBody(e);
            else if (cname == "CDataSunpou") ReadSunpouBody(e);
            else { jf.StopReason = "Unhandled class " + cname; jf.ParseErrors++; break; }
            jf.Entities.Add(e);
        }
        jf.BlockNames = ExtractBlockNames(data);
        return jf;
    }
}
'@

if (-not ("JwwParser" -as [type])) {
    Add-Type -TypeDefinition $script:JwwParserCs -Language CSharp
}

function Read-JwwFile {
    param([Parameter(Mandatory)][string]$Path)
    $bytes = [System.IO.File]::ReadAllBytes($Path)
    $parser = New-Object JwwParser (,$bytes)
    return $parser.Parse([System.IO.Path]::GetFileName($Path))
}
