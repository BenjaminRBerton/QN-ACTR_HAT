package qnactr.sim;

import java.awt.image.BufferedImage;
import java.io.IOException;
import java.net.MalformedURLException;
import java.net.URL;

import javax.imageio.ImageIO;

public class ImageResources
{
  public static BufferedImage biVisual;
  public static BufferedImage biAudio;
  public static BufferedImage biVocal;
  public static BufferedImage biLeftHand;
  public static BufferedImage biRightHand;
  public static BufferedImage biMouseCursor;
  
  static {
    
    try
    {
      biVisual = read("Visual.jpg");
      biAudio = read("Audio.jpg");
      biVocal = read("Vocal.jpg");
      biLeftHand = read("LeftHand.jpg");
      biRightHand = read("RightHand.jpg");
      biMouseCursor = read("MouseCursor.png");
      
    } catch (MalformedURLException e)
    {
      // TODO Auto-generated catch block
      e.printStackTrace();
    } catch (IOException e)
    {
      // TODO Auto-generated catch block
      e.printStackTrace();
    }
    
    
  }
  private static BufferedImage read(String name) throws IOException {
    URL bundled = ImageResources.class.getResource("/ImageResources/" + name);
    if (bundled != null) return ImageIO.read(bundled);
    return ImageIO.read(new URL(GlobalUtilities.getQNJProjectURI() + "QN-ACTR/ImageResources/" + name));
  }
}
