
package core;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public class Block {
    public int index;          // Block index
    public long timestamp;     // Timestamp of block creation
    public String data;        // Data stored in the block (e.g., transaction details)
    public String previousHash; // Hash of the previous block
    public  String hash;        // Hash of the current block's data

    // Constructor
    public Block(int index, long timestamp, String data, String previousHash) {
        this.index = index;
        this.timestamp = timestamp;
        this.data = data;
        this.previousHash = previousHash;
        this.hash = calculateHash();
    }

    // Method to calculate the hash using SHA-256
    public String calculateHash() {
        String input = index + timestamp + data + previousHash;
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] hash = digest.digest(input.getBytes());
            StringBuffer hexString = new StringBuffer();
            for (int i = 0; i < hash.length; i++) {
                String hex = Integer.toHexString(0xff & hash[i]);
                if (hex.length() == 1) hexString.append('0');
                hexString.append(hex);
            }
            return hexString.toString();
        } catch (NoSuchAlgorithmException e) {
            e.printStackTrace();
            return null;
        }
    }

    // Getter methods
     public int getIndex() {
        return index;
    }
      public long getTimeStamp() {
        return timestamp;
    }
       public String getData() {
        return data;
    }
    public  String getHash() {
        return hash;
    }

    public String getPreviousHash() {
        return previousHash;
    }
    
    
    // Override the toString() method
    @Override
    public String toString() {
        return "Block{" +
                "Index='" + index + '\'' +
                ", timestamp='" + timestamp + '\'' +
                ", data='" + data + '\'' +
                ", previoushash=" + previousHash + '\'' +
                ", hash=" + hash +
          '}';
    }
}