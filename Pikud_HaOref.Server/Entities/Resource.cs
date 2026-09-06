using System.Runtime.Serialization;

namespace PikudHaOref.Server
{
    [DataContract]
    public class Resource
    {
        [DataMember]
        public int SerialNumber { get; set; }
        [DataMember]
        public string Type { get; set; }
        [DataMember]
        public string StorageLocation { get; set; }
        [DataMember]
        public int Amount { get; set; }
        [DataMember]
        public bool Availability { get; set; }
        [DataMember]
        public int Eta { get; set; }
        [DataMember]
        public string Maintenance { get; set; }
        [DataMember]
        public int AssignedTeams { get; set; }
        [DataMember]
        public int AssignedMission { get; set; }
    }
}
