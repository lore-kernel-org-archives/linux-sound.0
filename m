Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797709006;
	b=p8fm7sjXLa1tVPOwgW2lsN+0dx/UYu9GVNSDZ51/03TZDSglOwxPkkSu+jjBCIi6Z9nz
	 R+1JNSKBkqQfXdAYZBC/yZlQ3agXq4MAAG7SnEd+cMXDzkhcfBIOzuJjJDUcG+sfT48Rj
	 9GMRFkuCCEQmh8lS9Tm/jH+5KSXmCiTmDcu/EtnPVveZMeMHmlKy/Dujk9OLQMU7ID6D8
	 KCCIBSqr7FiJBtTh/tcE275hlybqktCok4DcuGmqOCvG+tj3vqA6kXTBDVaj6XGt4xYt/
	 ycccxI/5Fqdr47D0/ImlDs0tf2Z0JADxIvMY8YuMOqx105Ee5APlS+w1x2YnHoQVLiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797709006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9xdVpM/tuRXX2nVq6op/sR38ra9K9VKlY+qmGMMrUH0=;
	b=BGw0useGZtmDANj71MTy4nDkT9v2jaqRBSyqbHUY05WdoGwAwxCxQASU7Nzs/WMmZZJa
	 hDbbmsfMHNPh839QSxhbyxNG6HkbcxmMnJx03Xd6X2+karaPbzD7DpHVXicklZzP2ldLe
	 SOh8HjPSH3YgfNrIw6UAABtK5gofC3D9ItJ1+itDr70Wtvmeg+kNVqAscxc8fGYnQSPKO
	 uZJ91psX0stMQ6I4mztgsQVeVPTwcAvpBc0p9226fMvPMw542aRGmYZxU9/a4xBlJ67vU
	 cG8ulPF69i6bmQCqD8uMdsK2xc7CwSqjIl0kxnn+8NHgovh5BbxSl93sxJPjoDGYs1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NA29BnMt;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB55606A32F
	for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 19:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FB55606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NA29BnMt
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f560026eb6so3437475ad.1
        for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 11:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797709005; x=1798313805; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9xdVpM/tuRXX2nVq6op/sR38ra9K9VKlY+qmGMMrUH0=;
        b=NA29BnMtv6Uq8gGEfY29ewWQiJrn1NAdErQ/XeAXgxyc4AzNWQWqGHd+6PRupyQ3p4
         4AqV0fbiOa+hQlBF1m17VkbDurjmc4NCvMaGJo9c3BQQg1gBbkQIgsK5Nu/GDJHrMisu
         sd5SUsiIL+U4e20rsvih7KwLB50vCVRlDGe1LgDhU4ypxLY7j+GsK5ZPuGyoFM8dF1mC
         /tNOFeBuH/uoxcTFwUiQsPijr/pp0dJ3aeTPxjXpZHNgL+FnzIF5KFNN2JNWjEj21Fm5
         Z1nlTWNNnlxjtNw6o3NtS8OEVwNal/4kFxaZ1f/UAPstccGeZY1rH28KR9n0gcCHefAm
         ue5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797709005; x=1798313805;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9xdVpM/tuRXX2nVq6op/sR38ra9K9VKlY+qmGMMrUH0=;
        b=d2FQ78XgsMiAUK8RWFfG2xY8s9iUH43dVb8HzfrYf0YPzULNUN9OWXn6GFo/m0T1K3
         cP+VAI8ngHl4rcXVeHOuMPxG0AOJquI84P/a4lFjmKxrL/iI/d7VxA/fA1EbZIl+vDh+
         TlIeU5p1KnA/Z+dhSHprZ9l/i7Uhbso4iPR/sROIoQDDCDm2Ol0t/ZKGa56wMJSWG2jF
         F7OKsim7+lEHbgUrnFqsamAwZyPmaOK7SS4zp+Fjfch9hmlzy8D3R2ddIoI6/r10EiHh
         WuxcP3c98yB0wLNB/iALZDwYogfBpP5f6O2CeQe6vazvtW7X9L/a5iZKQlbCYjRrQpvY
         zKeQ==
X-Forwarded-Encrypted: i=1; AL+hErFQJgyi9kOGgqTWhICd0RuajqMx1grU9TfP1D6uXy46fedc+6Fot9/bnboG5GXk5haY3nLidyPPoJn8Xw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFSHl9Whd5vcmfaq7Uiw/hEG2G3J1/BFq0M8W4oI12xLXwnRqsO
	fTsGztHDrsDHeZaMpcZ0zoZi6Dilqm8KZuWK3EFcsHOBOSsAayyJ7Igg
X-Gm-Gg: AZFdTZfIC4XnoPJ5UVmFQ7SiQtela7BnoEO2WXkGOWkru59yqkCfOIrAAzuJNPHZ0Cg
	e3zSvP6dMdLfkueI7JzcfWk42jFX10TSfaOV8iz3jcoQPoq0BmHNtVLcJ2iNEY+SJXITuv+a/1g
	xwE1f7qA2WG2CPa3qrpQ17sst+dFAJHdRIPDyXsLU0smwxhsk4IcdDUy0toeXR7q8EYF/+ar5ff
	eufWLqRln9in+t/ImOJEKGqBZSvE9tfF9jwkzhpaBM/eGRSBpIJuO+l/Cc2DE3quRUDFeZEoVyg
	YK5kwkZlgtFe+7r7XRp33S/vhNrAmFoxegJByKIWSQku4EVnTfP2vsMMOza67iPsuuiRIw7tTRx
	ku/jAZk8IlmdxQglOzloN1KPa4S3wmtDxeKoF9P2fsJwXKsDGr9oLZc0XFIjiUjTyVX2hBbygbe
	pwChxtyX3d85lI6MRDVVvlCZATCTxGkZsAj45hQx4AMaQH/30JSQqRmr1mA+MA5JGykAp4D/QL4
	azzXuJkIkiSisnZa6Sqi6mBgtERC08CxnqqnSJGHrDb4J+bZSb1EGmWbDp6xfXtmjcKsO56FjY+
	v8xMXRWWOEwtkOyhHv/Ho8IPZVGod3SYOp4J9cbxDUDXTUhHsqmwMuEDrgPAV6RJZ79vjCA=
X-Received: by 2002:a17:90b:3850:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b9b3ac1c2dmr3588961a91.2.1797709005344;
        Sat, 19 Dec 2026 11:36:45 -0800 (PST)
Received: from pohao-GE62-6QD ([211.76.56.141])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143aa9sm1964274a12.13.2026.12.19.11.36.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:36:44 -0800 (PST)
From: Phineas Su <pohaotw@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	Phineas Su <pohaotw@gmail.com>
Subject: [PATCH 1/2] ALSA: hda: intel: Bail out if the controller is inaccessible at probe
Date: Sun, 20 Dec 2026 03:36:30 +0800
Message-ID: <20261219193631.15948-2-pohaotw@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219193631.15948-1-pohaotw@gmail.com>
References: <20261219193631.15948-1-pohaotw@gmail.com>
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

pci_enable_device() succeeds even if the device cannot be brought out of
D3cold: do_pci_enable_device() deliberately ignores -EIO from
pci_set_power_state(), and only this is logged:

  Unable to change power state from D3cold to D0, device inaccessible

azx_first_init() then reads all ones from every controller register.
GCAP == 0xffff is decoded as 15 input and 15 output streams, so the
driver allocates 30 stream descriptors and goes on to look for codecs on
a controller that does not respond:

  number of I/O streams is 30, forcing separate stream tags
  hdaudio hdaudioC1D0: no AFG or MFG node found
  ...
  hdaudio hdaudioC1D7: no AFG or MFG node found

This happens e.g. with the HD-audio function of a MUXless NVIDIA GPU
that quirk_nvidia_hda() re-enables although the BIOS disabled it.

0xffff is never a valid GCAP value, as it would advertise the reserved
NSDO encoding 0b11. Return -ENODEV from azx_first_init() in that case so
that the probe fails early instead of creating bogus streams and codecs.

This problem was found, and the change drafted, with the help of an AI
coding assistant (Google Antigravity) while auditing the boot log of the
affected machine.

Signed-off-by: Phineas Su <pohaotw@gmail.com>
---

Notes:
    Testing: Built and boot-tested on MSI GE62 6QD (sound/for-next
    b68ca538670e, 7.4.0-rc3-test-d3cold+, without the denylist quirk).
    Confirmed 0000:01:00.1 aborts in azx_first_init() with "controller
    inaccessible (GCAP = 0xffff)", eliminating the 30-stream allocation and
    hdaudioC1D0..C1D7 errors; onboard Intel PCH audio works normally.

 sound/hda/controllers/intel.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/hda/controllers/intel.c b/sound/hda/controllers/intel.c
index 1f754f04e..556bcafd8 100644
--- a/sound/hda/controllers/intel.c
+++ b/sound/hda/controllers/intel.c
@@ -1965,6 +1965,10 @@ static int azx_first_init(struct azx *chip)
 
 	gcap = azx_readw(chip, GCAP);
 	dev_dbg(card->dev, "chipset global capabilities = 0x%x\n", gcap);
+	if (gcap == 0xffff) {
+		dev_err(card->dev, "controller inaccessible (GCAP = 0xffff)\n");
+		return -ENODEV;
+	}
 
 	/* AMD devices support 40 or 48bit DMA, take the safe one */
 	if (chip->pci->vendor == PCI_VENDOR_ID_AMD)
-- 
2.53.0

