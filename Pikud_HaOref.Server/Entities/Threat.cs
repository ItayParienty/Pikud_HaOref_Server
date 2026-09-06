using System;
using System.Runtime.Serialization;

namespace PikudHaOref.Server
{
    [DataContract]
    public class Threat
    {
        [DataMember]
        public int ThreatId { get; set; }
        [DataMember]
        public string Type { get; set; }
        [DataMember]
        public DateTime Date { get; set; }
        [DataMember]
        public DateTime Time { get; set; }
        [DataMember]
        public string City { get; set; }
        [DataMember]
        public string Region { get; set; }
        [DataMember]
        public string Severity { get; set; }
        [DataMember]
        public string Status { get; set; }
    }
}
