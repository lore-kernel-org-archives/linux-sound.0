Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031812;
	b=Me1IEYAvvV57CipQfB3Ztr9lNrx3ubWLMy0/jaNRZ6jb9kK8VqQlxPO2nSZp7yU/tFRT
	 0oHk8qEwhic+fveUIbXaIBJ05L/+XnjDdijjusbYuXklorf3Qy5Mo1RU7/SJQO0zwPmZe
	 g99rJO5o3NtO8KjvwvdSb2XiMjeNHEY9yIsWYGfQC2+MPqreez964KoP+bPrzAMjlpCZV
	 ZCXttZbmeByqhBy4hYsdLnjMwosq4GvIaeC7fctuoRW076vuB13e0YnZWKicX1pvSnMhg
	 5OdMDxJnJCP0gQ7ctp29pMTZFJR5cfW+CPWhoQ3nT/is5rpYTzmO460eVDguFY71uxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031812;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qOz+Fpj0APxawgS7xtgGW61ewvBVMtNszjcr2Ql6oPc=;
	b=vwf1adMW33y+1SYzUfKUSCziQtkZvG5O8KfCj3HIHkJIpfb7lhFrT78wEc2ACo53mIhn
	 /VIM11+pgrXskKHCXg6PlklfF2wZLkouP5zCsdlSKJx4Il3Z+tPGstxJbGKD1ciCIEyoU
	 aswu5u3j3H4WmXyzFNZHiGvOzaqRYF+meJonVN60Gfuc6hWS1SFtEC+vvSm64fDOyY4SN
	 +sG5MqqXVo+nkzHzT7PEIOuXWMyG64m4s+bZ4KaYAJrJoL62n1hUlxRT1nItOZ1DQ6ppy
	 IbnriulVglLWMzDG4uDobhmiNdm/+9M0GBuGn6ajnRkZ+DllWL1tr/yey8grFF4w+tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=k6o1SuuN;
	arc=none smtp.remote-ip=203.205.221.209
Received: from out203-205-221-209.mail.qq.com (out203-205-221-209.mail.qq.com [203.205.221.209])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 872DD606A31A;
	Wed, 23 Dec 2026 13:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 872DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=k6o1SuuN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798031807;
	bh=qOz+Fpj0APxawgS7xtgGW61ewvBVMtNszjcr2Ql6oPc=;
	h=From:To:Cc:Subject:Date;
	b=k6o1SuuNo7GrDvdapDXgXPmLVqLL7gP7KFFbUmO9Y7fov1wTViWiEuuj7sRDGo/j/
	 kYRF0ym5/YguyaDn/3btEh3Q5Lg9E7eUDQsl/DOvmp3THxeqnCVTn6iGMbGnN1unUm
	 FtIIjx7uW5nKBosZKIhijkb/lTtr0HA0srOyGBuo=
Received: from lab420-MS-7D42 ([240e:604:761::646:697f])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 42CA540B; Wed, 23 Dec 2026 21:16:44 +0800
X-QQ-mid: xmsmtpt1798031804t4zqvhef7
Message-ID: <tencent_B121139B701C70C59A9D1282D15EF51E6B06@qq.com>
X-QQ-XMAILINFO: NMiAo2azIaDA9mGnAfYU/BwbYI0TWbnrZFN2ipclGfVDXWDKarpjLjyLasADYn
	 Azp8EpRZPb2ER7vmWfl2RIEwJKE/2wcT3dAb8Y7AOWrOAgVxa7E1PwlFsOcp+jjOfekaMlBFPhXU
	 di/dXBiuK+S8Jpgem+u0Ko2KMSoi1YMGKWvcOp00ZuyW2VlAsTGm3CboViODb4RJJSzfqCR2+VOi
	 1DVs3gwvmlrHCNAi/bSL0EdamJ6L+KQPlSss6OBimsRzwFTFMxA9KBCZI1jYt+yvVPv1YtWlz+Tq
	 sbhidv6nf9NDEHKxPecFJhH0ssBJQouV7/6YbnILpxl0Vri1RY3lOmSYnKrhHleWvCd00fvte+xd
	 F3494uzsQ+RzrELZurHg3YOXnTYN4QFOalZ+zJisWwiM/gzaO+wARTGMNQYOmUmx6CaQ9MCJ1w15
	 TS1b5m5ON9snxSX97BPckex2B4dw029BuCicUtYbqK5e5wFo4GNjOA6IGMhnblsNpX2iq8FrBfR1
	 rVYWyQitsKxpjZ3TkvpMsdUvDW3SIQD7P/m4OPG++pvyrP4eZRGaBf9JI/60DX9sO1svWXbR9+uL
	 NTL0lexoweAlpsgS3vfjQPo2PIU/fuEhDDykwlASTDrG4Ku6LgIpYe3PAs0GHPKV7zGdOFqrRfh5
	 E6NtMuSkxPBSWnHj465tRsfpKgQELymffFedlGPeQU8Ek0gd9Wnp9zRM8OYaKlXlQNGuBeiG8Thy
	 9phLwdEtTT0cDUG63tTs3HqVCx+xPoskc++7Yc+x3uiUaVcPlp9eu6A92OksIwi+cpN1UFI9Re71
	 xk9iefH4K6OmNmZt+aXY51Dnhzc3puMT3/MCNLOjM2up81UHauktbVVMXWccQ+3/PcK63BRJPJLi
	 0WJITG256AyqFsax0bmJ4PDtHLY41ZbRotkrrGWCMDXhFrAq4yRSfcDrvzae1sFak9LprOr/2bwg
	 yutKrBRIjSbg8qK5qcbLkopzfJTXV0EiSKDwxsu4wdEo832buU3rTHoNv1SFXj/GzAqWDX8H8b0a
	 jBNfo0SgFkx9SO6blsLqf9+X0Nyjjhn92cQfXg9uoRn/rss1Va1IiJb3ps+hGS3gHJR9uLR40OEJ
	 00a3olAo8XhfVxYnsBIAzsDrTtI1b3vBvgSysax+HtzI+NDBjhTR77J05NbA==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Wencong Xu <xuwencong2003@foxmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>,
	linux-sound@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: usb-audio: shut down chip on unbind of unused interface
Date: Wed, 23 Dec 2026 21:16:39 +0800
X-OQ-MSGID: <20261223131639.1755227-1-xuwencong2003@foxmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Secondary AudioStreaming and MIDI interfaces claimed via
usb_driver_claim_interface() store USB_AUDIO_IFACE_UNUSED in their
intfdata.

Currently usb_audio_disconnect() returns immediately when the interface
data is USB_AUDIO_IFACE_UNUSED, without setting chip->shutdown or waiting
for in-flight snd_usb_lock_shutdown() users to finish.  If a claimed
AudioStreaming interface is unbound via sysfs while an ALSA PCM substream
is closing (SNDRV_PCM_IOCTL_HW_FREE), usb_unbind_interface() proceeds to
usb_set_interface(udev, iface, 0) concurrently with
snd_usb_endpoint_close() -> endpoint_set_interface() ->
usb_set_interface(chip->dev, iface, 0) for the same interface, without
holding any common lock.

Both threads can then enter remove_intf_ep_devs() -> usb_remove_ep_devs()
and invoke device_unregister(&ep_dev->dev) twice on the same ep_dev,
triggering a KASAN null-ptr-deref in klist_del() or slab-use-after-free
in sysfs_unmerge_group().

Fix this by extracting usb_audio_shutdown_chip() and invoking it under
register_mutex for the snd_usb_audio instance bound to the parent
usb_device when usb_audio_disconnect() is called on a
USB_AUDIO_IFACE_UNUSED interface.  This sets chip->shutdown, waits for
in-flight users (chip->usage_count) to drain via snd_refcount_sync(),
and disconnects the card components before usb_unbind_interface() calls
usb_set_interface().  chip->num_interfaces is left unchanged so card
release still happens when the primary probed interface(s) disconnect.

Tested with an equivalent backport on v6.18.68 (wait_event() on
chip->usage_count, KASAN + LOCKDEP): the race reproduces within ~15
attempts before the patch, and 90s of continuous race testing shows no
crashes or lockdep warnings after it.

Link: https://lore.kernel.org/all/tencent_751F019FAC9D28B51911574FB1D632210B0A@qq.com/
Signed-off-by: Wencong Xu <xuwencong2003@foxmail.com>
---
Note: based on torvalds/linux master (snd_refcount_sync()); the v6.18.68
test used the equivalent wait_event() form.

 sound/usb/card.c | 37 ++++++++++++++++++++++++++++++-------
 1 file changed, 30 insertions(+), 7 deletions(-)

diff --git a/sound/usb/card.c b/sound/usb/card.c
--- a/sound/usb/card.c
+++ b/sound/usb/card.c
@@ -1138,6 +1138,18 @@ static int usb_audio_probe(struct usb_in
  * we need to take care of counter, since disconnection can be called also
  * many times as well as usb_audio_probe().
  */
+static void usb_audio_shutdown_chip(struct snd_usb_audio *chip)
+{
+	if (atomic_inc_return(&chip->shutdown) == 1) {
+		/* wait until all pending tasks done;
+		 * they are protected by snd_usb_lock_shutdown()
+		 */
+		snd_refcount_sync(&chip->usage_count);
+		snd_card_disconnect(chip->card);
+		usb_audio_disconnect_components(chip);
+	}
+}
+
 static bool __usb_audio_disconnect(struct usb_interface *intf,
 				   struct snd_usb_audio *chip,
 				   struct snd_card *card)
@@ -1147,14 +1159,7 @@ static bool __usb_audio_disconnect(struc
 	if (platform_ops && platform_ops->disconnect_cb)
 		platform_ops->disconnect_cb(chip);
 
-	if (atomic_inc_return(&chip->shutdown) == 1) {
-		/* wait until all pending tasks done;
-		 * they are protected by snd_usb_lock_shutdown()
-		 */
-		snd_refcount_sync(&chip->usage_count);
-		snd_card_disconnect(card);
-		usb_audio_disconnect_components(chip);
-	}
+	usb_audio_shutdown_chip(chip);
 
 	if (chip->quirk_flags & QUIRK_FLAG_DISABLE_AUTOSUSPEND)
 		usb_enable_autosuspend(interface_to_usbdev(intf));
@@ -1167,13 +1172,29 @@ static bool __usb_audio_disconnect(struc
 	return true;
 }
 
+static void usb_audio_disconnect_unused(struct usb_interface *intf)
+{
+	struct usb_device *dev = interface_to_usbdev(intf);
+	int i;
+
+	guard(mutex)(&register_mutex);
+	for (i = 0; i < SNDRV_CARDS; i++) {
+		struct snd_usb_audio *chip = usb_chip[i];
+
+		if (chip && chip->dev == dev)
+			usb_audio_shutdown_chip(chip);
+	}
+}
+
 static void usb_audio_disconnect(struct usb_interface *intf)
 {
 	struct snd_usb_audio *chip = usb_get_intfdata(intf);
 	struct snd_card *card;
 
-	if (chip == USB_AUDIO_IFACE_UNUSED)
+	if (chip == USB_AUDIO_IFACE_UNUSED) {
+		usb_audio_disconnect_unused(intf);
 		return;
+	}
 
 	card = chip->card;
 	if (__usb_audio_disconnect(intf, chip, card))

