Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.240
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041288;
	b=By8pYOcGB7lktU3/UDgm8NlXcS2KHlbh+znvrPlbPg7iFJJ8fbJeJ7EDHWHPS2Ahf7D0
	 kxZaoznbaQ6ujgAxklWzpiTWV7tIVxWWuBAxEiRmfXUi61f6FLQUjTvyqPQAfLxgPYLEQ
	 fbm7VzQlJhkKxc6YA0p3FWfv2nvG5G6+uHtuPE/GDHqiWzCP+g98n05axPuZ2fW+GR6MY
	 9FitmDZkvBl16AoQY2FgDNZ1g/bAdfrQqjkVjcU+CiM3WfqBRcqujJeFY69OjHPXXWz24
	 sTpiHE5jmTwUqN4cgq5oyqELVSvXOlsJ2aadyQD0lEnj1oZP5cfF9VS8iOXSG5eYFgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041288;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/amOJxf9XIHE1MB3aO9Dmxyaj0P0ETGKZ0zX8TC8zlY=;
	b=15Ai1pAjWsWAPM2Hx1Ce9p2lf6cfso4dPKUcfE3asjhfwLyxZBlfOZ3l+CcaYVJUOpVM
	 i8JO6FuHeOSkh6+IEQqJE03zUxOuM0pF4uR+LhBeDkZwzyaBntoQMSjfsrITZAzX7v43v
	 NZQRZDaTRIrdp5Ls09Sl00GsvSGHswF6LklpBJFGiJABV1ArrRvNFVZ1y0RFzXl19DVQC
	 wyJl6UG6H75msxY9OCuUfZSFzuefMdWG+YekjWBsGGQZwaA7pE0RI2s6EhbGU6sL1eBgM
	 gWPBK7Tv+WZW4mjSrcdP+ucQk0jPONNpaE8OrRAxUcx6GkJ3zgIeUjp1KZjHejxHjQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=IiEPHi0R;
	arc=none smtp.remote-ip=203.205.221.240
Received: from out203-205-221-240.mail.qq.com (out203-205-221-240.mail.qq.com [203.205.221.240])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C13606A31A;
	Wed, 23 Dec 2026 15:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7C13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=IiEPHi0R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798041276;
	bh=/amOJxf9XIHE1MB3aO9Dmxyaj0P0ETGKZ0zX8TC8zlY=;
	h=From:To:Cc:Subject:Date;
	b=IiEPHi0ROITqHS/ItbPuEgtHCNDRjk2tVEGEB5hu3kmLEfJfotEiahXTm7+Hhpz1C
	 JxRrUTNLSMwdLvWIgR988Z6BW0viHF9oDMuWOPMajK1C/EgHQgE0ZUcj0rMJv8S4jJ
	 8hleMZQ6qtPYOVNQYROYLZUIDOcRjzrFL/5YYVGc=
Received: from lab420-MS-7D42 ([36.110.14.157])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id DA1350CA; Wed, 23 Dec 2026 23:54:33 +0800
X-QQ-mid: xmsmtpt1798041273t2f4ynac1
Message-ID: <tencent_A28549421819D87CED4049CF88A17A825505@qq.com>
X-QQ-XMAILINFO: M6YigFOjAcJuyA8BNvKj+pVemyasB0vrJoiFgDUXYPq+5KavtDmDE79JbTQSam
	 VV6xkAvkK9n6lbQdVP5ME0M3wGvD6cImsjHqHksM8jUzlFIzMvPQ0dNmewr5cezq4sLOvgrTrrD1
	 4Fnn/4t9eQ+P5EihgGZUt2bMk+XeuRwlhA3LtUhMo6L6tzg6dGsX/fM7dWhZXAhLxu9Ge7L+PtYb
	 j/3fpR/3MdChRtC2YBUXpdS5SsZkvcQigHfHux1tKw0kBrsYjrhcKkZb3zNjXsNXTILea8cEWERA
	 cUuHQf/UYnMr2mNAxNRoP7yzfUFtm6pp66IOh6AMzXRAcu0lXjfIg8hC8qhqR99DVq7IYTgK6iA0
	 wb8s3PnkqrKdliuUAAMh2mavLQIZtSXWLtQUk2EDzmBHMLTGE7AVuWlktRECo9xXqmBv4QmLK1fD
	 mzL+I/glKSWd5OXLwponbmC5An5QNLQIZoRMDbO2l07QfQMqB9t77qJa3SVUNvetf6tChWAaLi4q
	 zP4Ir6JMm1CSPuYieb0jxzTwZLpNV/ZSF1BArPwRZthnvlHgz4IAH2JjPocwifdUfvYO6qeQjzKD
	 y87LUNsTzqlwqiQJMzq1RV3819GFxDSQoBS+NhO3deTHhHF2rqoGtqE1Rko341QnDVCvKa62Piyb
	 mQLdjoutHJDUdiEAbn16N0C8lcwk78mP8yq/7ki5mrlrMdj/TrCAI8eytMhP45NaqyjgjDwPpxHz
	 LVYaTt1FaDUYpvThCLihCnPOZPHQ3Lj4YOOKsORZIxnkPtBvnudUKv5rPsC4q136SE+Of7ZEuirc
	 yKCA9QzOpoSyTq9xnjyfSkv8RIpB34k5voTNkvAmIxQReXWgRu5J01m+54CQG4phe/ZjRY94ao5M
	 c1cfmKeTvf9cqijzEpxVGYddo08kjY1/mLLvauCp/3mYX3mkyc3CDUznGq1ODxvc+ulyhIG9GAHd
	 5TVZNM0q15ujDyntZHKCCThQTfrrBMZhJI5vjJuuz2TPCeMjiw/36zAbS9DwElB95kCX+BVyhA0+
	 ehFSsDiI895eqsNrFTO5/9LKMoVgJR+IYE/8/RBlaS6X+UJLVmLclZmimdA/NodImoU3BCJK+zkK
	 beQqVK
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Wencong Xu <xuwencong2003@foxmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>,
	linux-sound@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ALSA: usb-audio: shut down chip on unbind of unused interface
Date: Wed, 23 Dec 2026 23:54:30 +0800
X-OQ-MSGID: <20261223155430.1790178-1-xuwencong2003@foxmail.com>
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
USB_AUDIO_IFACE_UNUSED interface (guarded by !chip->shutdown so
disconnect_cb() is not called redundantly on subsequent unbinds).

Track whether snd_usb_autoresume() actually acquired autopm references in
a dedicated chip->autopm_active flag (separate from chip->active, which
is also bumped by usb_audio_resume() without taking an autopm reference),
and release any remaining reference via usb_autopm_put_interface_async()
once in-flight users have drained.  Also guard usb_audio_suspend() and
usb_audio_resume() with chip->shutdown so PM callbacks do not touch
disconnected components while the primary interface remains bound (if a
device was already suspended before an unused interface unbind, the
subsequent resume returns early since the card is already disconnected).

Tested with an equivalent backport on v6.18.68 (wait_event() on
chip->usage_count, KASAN + LOCKDEP): the race reproduces within ~15
attempts before the patch, and 90s of continuous race testing shows no
crashes or lockdep warnings after it.

Link: https://lore.kernel.org/all/tencent_751F019FAC9D28B51911574FB1D632210B0A@qq.com/
Signed-off-by: Wencong Xu <xuwencong2003@foxmail.com>
---
v2:
- Guard usb_audio_suspend() and usb_audio_resume() with chip->shutdown so
  PM callbacks do not touch disconnected components while the primary
  interface remains bound.
- Call platform_ops->disconnect_cb() once in usb_audio_disconnect_unused()
  before tearing down card components (skipped if already shut down).
- Track autopm references via a dedicated chip->autopm_active flag instead
  of inferring from chip->active, and release any remaining reference via
  usb_autopm_put_interface_async() after shutdown drain.
- Drop the unused card parameter from __usb_audio_disconnect(), break
  after matching the owning chip, and keep the counter comment directly
  above __usb_audio_disconnect().

 sound/usb/card.c     | 61 +++++++++++++++++++++++++++++++++++++++++++++--------------
 sound/usb/usbaudio.h |  1 +
 2 files changed, 48 insertions(+), 14 deletions(-)

diff --git a/sound/usb/card.c b/sound/usb/card.c
--- a/sound/usb/card.c
+++ b/sound/usb/card.c
@@ -1134,27 +1134,31 @@ static int usb_audio_probe(struct usb_in
 	return err;
 }
 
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
 /*
  * we need to take care of counter, since disconnection can be called also
  * many times as well as usb_audio_probe().
  */
 static bool __usb_audio_disconnect(struct usb_interface *intf,
-				   struct snd_usb_audio *chip,
-				   struct snd_card *card)
+				   struct snd_usb_audio *chip)
 {
 	guard(mutex)(&register_mutex);
 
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
@@ -1167,16 +1171,42 @@ static bool __usb_audio_disconnect(struc
 	return true;
 }
 
+static void usb_audio_disconnect_unused(struct usb_interface *intf)
+{
+	struct usb_device *dev = interface_to_usbdev(intf);
+	int i, j;
+
+	guard(mutex)(&register_mutex);
+	for (i = 0; i < SNDRV_CARDS; i++) {
+		struct snd_usb_audio *chip = usb_chip[i];
+
+		if (!chip || chip->dev != dev)
+			continue;
+		if (!atomic_read(&chip->shutdown)) {
+			if (platform_ops && platform_ops->disconnect_cb)
+				platform_ops->disconnect_cb(chip);
+			usb_audio_shutdown_chip(chip);
+		}
+		if (atomic_xchg(&chip->autopm_active, 0)) {
+			for (j = 0; j < chip->num_interfaces; j++)
+				usb_autopm_put_interface_async(chip->intf[j]);
+		}
+		break;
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
-	if (__usb_audio_disconnect(intf, chip, card))
+	if (__usb_audio_disconnect(intf, chip))
 		snd_card_free_when_closed(card);
 }
 
@@ -1234,6 +1264,7 @@ int snd_usb_autoresume(struct snd_usb_au
 			return err;
 		}
 	}
+	atomic_set(&chip->autopm_active, 1);
 	return 0;
 }
 EXPORT_SYMBOL_GPL(snd_usb_autoresume);
@@ -1246,6 +1277,8 @@ void snd_usb_autosuspend(struct snd_usb_
 		return;
 	if (!atomic_dec_and_test(&chip->active))
 		return;
+	if (!atomic_xchg(&chip->autopm_active, 0))
+		return;
 
 	for (i = 0; i < chip->num_interfaces; i++)
 		usb_autopm_put_interface(chip->intf[i]);
@@ -1260,7 +1293,7 @@ static int usb_audio_suspend(struct usb_
 	struct usb_mixer_interface *mixer;
 	struct list_head *p;
 
-	if (chip == USB_AUDIO_IFACE_UNUSED)
+	if (chip == USB_AUDIO_IFACE_UNUSED || atomic_read(&chip->shutdown))
 		return 0;
 
 	if (!chip->num_suspended_intf++) {
@@ -1294,7 +1327,7 @@ static int usb_audio_resume(struct usb_i
 	struct list_head *p;
 	int err = 0;
 
-	if (chip == USB_AUDIO_IFACE_UNUSED)
+	if (chip == USB_AUDIO_IFACE_UNUSED || atomic_read(&chip->shutdown))
 		return 0;
 
 	atomic_inc(&chip->active); /* avoid autopm */
diff --git a/sound/usb/usbaudio.h b/sound/usb/usbaudio.h
--- a/sound/usb/usbaudio.h
+++ b/sound/usb/usbaudio.h
@@ -42,6 +42,7 @@ struct snd_usb_audio {
 	struct mutex mutex;
 	unsigned int system_suspend;
 	atomic_t active;
+	atomic_t autopm_active;
 	atomic_t shutdown;
 	struct snd_refcount usage_count;
 	u64 quirk_flags;

