package com.zumba.model;

public class Batch {
    private int bid;
    private String batchName;
    private String timing;      // e.g. "Morning 6:00 AM" or "Evening 6:00 PM"

    public Batch() {}

    public Batch(int bid, String batchName, String timing) {
        this.bid = bid;
        this.batchName = batchName;
        this.timing = timing;
    }

    public int getBid()              { return bid; }
    public void setBid(int bid)      { this.bid = bid; }

    public String getBatchName()                  { return batchName; }
    public void setBatchName(String batchName)    { this.batchName = batchName; }

    public String getTiming()                { return timing; }
    public void setTiming(String timing)     { this.timing = timing; }
}
