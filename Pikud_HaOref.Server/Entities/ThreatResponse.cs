using System;
using System.Runtime.Serialization;

namespace PikudHaOref.Server
{
    [DataContract]
    public class ThreatResponse
    {
        [DataMember]
        public int ResponseId { get; set; }
        [DataMember]
        public int ThreatId { get; set; }
        [DataMember]
        public string ActionType { get; set; }
        [DataMember]
        public string Status { get; set; }
        [DataMember]
        public DateTime Date { get; set; }
        [DataMember]
        public DateTime Time { get; set; }
        [DataMember]
        public string Coords { get; set; }
        [DataMember]
        public int Resources { get; set; }
        [DataMember]
        public int TeamsAssigned { get; set; }
    }
}
