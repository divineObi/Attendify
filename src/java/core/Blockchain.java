package core;

import java.util.ArrayList;

/**
 *
 * @author USER
 */
public class Blockchain {
    public ArrayList<Block> chain; 

   
    public Blockchain() {
        chain = new ArrayList<>();
        // Create genesis block
        Block genesisBlock = new Block(0, System.currentTimeMillis(), "Genesis Block", "0");
        chain.add(genesisBlock);
    }

    
    public void addBlock(Block newBlock) {
        newBlock.previousHash = getLatestBlock().getHash(); 
        newBlock.hash = newBlock.calculateHash(); 
        chain.add(newBlock); 
    }

  
    public Block getLatestBlock() {
        return chain.get(chain.size() - 1);
    }

    
    public boolean isChainValid() {
        for (int i = 1; i < chain.size(); i++) {
            Block currentBlock = chain.get(i);
            Block previousBlock = chain.get(i - 1);

            // Compare current block's stored hash with recalculated hash
            if (!currentBlock.getHash().equals(currentBlock.calculateHash())) {
                return false;
            }

            // Compare previous block's hash with current block's previous hash
            if (!currentBlock.getPreviousHash().equals(previousBlock.getHash())) {
                return false;
            }
        }
        return true; // Blockchain is valid if all blocks are consistent
}
}
