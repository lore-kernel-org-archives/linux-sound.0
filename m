Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.16.231.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080924;
	b=C4lQEWHIsaBxSGdZ+3DJh98ot1wrIU0QE43RDTBwBwlYpe8n3TYVjkhmXXByY2Qfjhkg
	 FhOWK/pmYW/o8U+JQ6ZOOYI2SYWS6vv7DRd8azxg24RVykfzxBaIzT0Z/3+dczKRCitWh
	 TMZNwY8zrZPcuWVwVoLT1ZLJznR7HdO8R2f7kHgkMVfC8RO2hwHD7J173SpU60GrxaCF8
	 2VMHPXgVuD4NfWqg5NFwgAKnsIzu+4KZB2FEwz1utBnMcGWLdo66kv1Lk1gHzJHOMsBTl
	 w58ZMmuSQ6V/UodABoFG+Z1zHe2huz1uNBdSGDMZ9nt9OsWNhdX5MlWt6diATcjsj1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080924;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=U7a9LILXn5xEYQ8xFOfR5h+IeGziF9v6y2AgRszpm2A=;
	b=Eezz8X4/zXVmsrthPJgHE7ZubN/zmk5BMaBg/IJ1HWAueeXUDCd7Mu5EfkqEuQxFuM8h
	 2iL1GDhWdlmK+M18AokD82JV1eDz/V3Zb4vZPk3P+ZzL8oKGROfCmv1wJXthltQPNqLBx
	 KpIYJ5hhse+xQsu59hceCmBeYBvoyAlISPk6Gmr9Hfqm8QiFCLYxrok2AC42XXkqnOjMc
	 jTqpij9rPhYA3ElrLGuwvdOZiygcxQaCvvmxWdgTaq3htfFtIlBJvOYPrqNNu9rkuSR9Z
	 kWQCA0XMwW9+mspEB/Bn0RZQtBkcyqgYZpTMjWQSNUTUC7OgbaWkCZ0zFLf4qIUNp5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=b4.vu;
	spf=pass smtp.mailfrom=b4.vu;
	dkim=pass header.d=b4.vu header.i=@b4.vu header.a=rsa-sha256 header.s=m1 header.b=cpNF12u7;
	arc=none smtp.remote-ip=203.16.231.148
Received: from m.b4.vu (m.b4.vu [203.16.231.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2986606A31A
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 13:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2986606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=b4.vu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=b4.vu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=b4.vu header.i=@b4.vu header.a=rsa-sha256 header.s=m1 header.b=cpNF12u7
Received: by m.b4.vu (Postfix, from userid 1000)
	id 76A85604B97F; Sat, 12 Dec 2026 23:38:34 +1030 (ACDT)
DKIM-Filter: OpenDKIM Filter v2.11.0 m.b4.vu 76A85604B97F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=b4.vu; s=m1;
	t=1797080914; bh=U7a9LILXn5xEYQ8xFOfR5h+IeGziF9v6y2AgRszpm2A=;
	h=Date:From:To:Cc:Subject:From;
	b=cpNF12u7GmtJOpTdGrhVPSOilJ3mFkx/L8NPbVx0q8jju6GTTljydckqdSdhYsBEl
	 5Pg3YFGhbSVX0Qw02olGM3jVrU1U3qogC7g3IYPsVh7EixjIqvZRbv20GK7HuNxr3N
	 PwPcNweDdxDTZYEbkKA2OLijSOLlvgfIwjz6FHB8wfkk0MKyn7m6qGC1EU0LXcGZpv
	 wPPEBUAgolqyofm48k+G9d0oxzZXbAaaubQ+D738NyIoIk8JhZ6YNnffGPXcrX88F+
	 qGc0s6nAuz4taQFCntNiCRuanPoVmJVcflZc7qHtEkVUtkoHGaFq/Q1ojtbJyFp/m8
	 AUriimJ/+MXHg==
Date: Sat, 12 Dec 2026 23:38:34 +1030
From: "Geoffrey D. Bennett" <g@b4.vu>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: usb-audio: Don't wait for interfaces a quirk rejects
Message-ID: <ax1HUrRwXPB7vT0K@m.b4.vu>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

find_last_interface() records the last interface that matches
usb_audio_ids, and the card is registered once that interface is
probed, or at an earlier interface if the last one is already
claimed. A quirk with a fixed ifnum makes usb_audio_probe() reject
every other interface matching that entry, so when a rejected
interface comes last, the card is registered only if that interface
has already been claimed.

The DOREMiDi MPC-20 MIDI pedal converter uses the CH345's USB ID
(1a86:752d), whose quirk has .ifnum = 1, and also has CDC interfaces
2 and 3. Their union descriptor names interfaces 0 and 1, so cdc-acm
doesn't bind them, and the card created at interface 1 is never
registered.

Move the quirk lookup, including any quirk alias, and the ifnum checks
from usb_audio_probe() into helpers, and have find_last_interface()
skip the interfaces the probe rejects. The QUIRK_NODEV_INTERFACE check
is included to match the probe; the current entries reject every
interface of their devices, so no card is created for them.

Fixes: 6392dcd1d0c7 ("ALSA: usb-audio: Register card at the last interface")
Cc: stable@vger.kernel.org
Signed-off-by: Geoffrey D. Bennett <g@b4.vu>
---
 sound/usb/card.c | 90 ++++++++++++++++++++++++++++++++++--------------
 1 file changed, 64 insertions(+), 26 deletions(-)

diff --git a/sound/usb/card.c b/sound/usb/card.c
index 59979b793fe9..93082c415da3 100644
--- a/sound/usb/card.c
+++ b/sound/usb/card.c
@@ -823,23 +823,6 @@ static int check_delayed_register_option(struct snd_usb_audio *chip)
 
 static const struct usb_device_id usb_audio_ids[]; /* defined below */
 
-/* look for the last interface that matches with our ids and remember it */
-static void find_last_interface(struct snd_usb_audio *chip)
-{
-	struct usb_host_config *config = chip->dev->actconfig;
-	struct usb_interface *intf;
-	int i;
-
-	if (!config)
-		return;
-	for (i = 0; i < config->desc.bNumInterfaces; i++) {
-		intf = config->interface[i];
-		if (usb_match_id(intf, usb_audio_ids))
-			chip->last_iface = intf->altsetting[0].desc.bInterfaceNumber;
-	}
-	usb_audio_dbg(chip, "Found last interface = %d\n", chip->last_iface);
-}
-
 /* look for the corresponding quirk */
 static const struct snd_usb_audio_quirk *
 get_alias_quirk(struct usb_interface *intf, unsigned int id)
@@ -864,6 +847,62 @@ get_alias_quirk(struct usb_interface *intf, unsigned int id)
 	return NULL;
 }
 
+/*
+ * return the quirk for intf: the alias ID's quirk if a quirk alias
+ * applies, otherwise the one from the matched usb_id
+ */
+static const struct snd_usb_audio_quirk *
+get_iface_quirk(struct usb_interface *intf, const struct usb_device_id *usb_id,
+		bool alias, unsigned int id)
+{
+	if (alias)
+		return get_alias_quirk(intf, id);
+	return (const struct snd_usb_audio_quirk *)usb_id->driver_info;
+}
+
+/*
+ * return 0 if the quirk allows probing interface ifnum, or the error
+ * usb_audio_probe() should return
+ */
+static int check_quirk_ifnum(const struct snd_usb_audio_quirk *quirk,
+			     int ifnum)
+{
+	if (!quirk)
+		return 0;
+	if (quirk->ifnum >= 0 && ifnum != quirk->ifnum)
+		return -ENXIO;
+	if (quirk->ifnum == QUIRK_NODEV_INTERFACE)
+		return -ENODEV;
+	return 0;
+}
+
+/*
+ * look for the last interface that we will probe and remember it;
+ * alias says whether chip->usb_id comes from a quirk alias
+ */
+static void find_last_interface(struct snd_usb_audio *chip, bool alias)
+{
+	struct usb_host_config *config = chip->dev->actconfig;
+	const struct snd_usb_audio_quirk *quirk;
+	const struct usb_device_id *match;
+	struct usb_interface *intf;
+	int i, ifnum;
+
+	if (!config)
+		return;
+	for (i = 0; i < config->desc.bNumInterfaces; i++) {
+		intf = config->interface[i];
+		match = usb_match_id(intf, usb_audio_ids);
+		if (!match)
+			continue;
+		ifnum = intf->altsetting[0].desc.bInterfaceNumber;
+		quirk = get_iface_quirk(intf, match, alias, chip->usb_id);
+		if (!check_quirk_ifnum(quirk, ifnum))
+			chip->last_iface = ifnum;
+	}
+	usb_audio_dbg(chip, "Found last interface = %d\n", chip->last_iface);
+}
+
 /* register card if we reach to the last interface or to the specified
  * one given via option
  */
@@ -930,24 +969,23 @@ static int usb_audio_probe(struct usb_interface *intf,
 			   const struct usb_device_id *usb_id)
 {
 	struct usb_device *dev = interface_to_usbdev(intf);
-	const struct snd_usb_audio_quirk *quirk =
-		(const struct snd_usb_audio_quirk *)usb_id->driver_info;
+	const struct snd_usb_audio_quirk *quirk;
 	struct snd_usb_audio *chip;
 	int i, err;
 	struct usb_host_interface *alts;
 	int ifnum;
+	bool alias;
 	u32 id;
 
 	alts = &intf->altsetting[0];
 	ifnum = get_iface_desc(alts)->bInterfaceNumber;
 	id = USB_ID(le16_to_cpu(dev->descriptor.idVendor),
 		    le16_to_cpu(dev->descriptor.idProduct));
-	if (get_alias_id(dev, &id))
-		quirk = get_alias_quirk(intf, id);
-	if (quirk && quirk->ifnum >= 0 && ifnum != quirk->ifnum)
-		return -ENXIO;
-	if (quirk && quirk->ifnum == QUIRK_NODEV_INTERFACE)
-		return -ENODEV;
+	alias = get_alias_id(dev, &id);
+	quirk = get_iface_quirk(intf, usb_id, alias, id);
+	err = check_quirk_ifnum(quirk, ifnum);
+	if (err < 0)
+		return err;
 
 	err = snd_usb_apply_boot_quirk(dev, intf, quirk, id);
 	if (err < 0)
@@ -1004,7 +1042,7 @@ static int usb_audio_probe(struct usb_interface *intf,
 			err = -ENODEV;
 			goto __error;
 		}
-		find_last_interface(chip);
+		find_last_interface(chip, alias);
 	}
 
 	if (chip->num_interfaces >= MAX_CARD_INTERFACES) {
-- 
2.56.1

