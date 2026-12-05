Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796463499;
	b=DUp+PimIMkUjFlro9NW260ZFj9rsiVImj5Bl6yN61SEZf7H7C/MKHWaggfbmRSKS51mu
	 +mDTauFg02op9ns3oqPk/usz28DcxAeo3LkIVSekn8xkYF0qhIDHSK4WhkfTAAi4aJUXY
	 nJ0VCcOqAE5xRzM5cwipqP72YYD4k3wBSId024/8bYdUG2oqe4iK6kRg33fJGbdL7OdUW
	 x1UQpbHui9gvpJqjH02So+50nKxXr/nv9siGHBtnYzeXC6nIoSqD2sKeHP0Nz2I7Zb8BK
	 bSuJGolDrMMjvBoheuI1JRtB71KKJVbQtkn7V0NRqWeo9xxybt1act0nBRyPiOl3Tcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796463499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yeuBeBcRTOOTOmZUfspdPCb1uST+O1xqJumUAtEYq+E=;
	b=tyMpT0BJZtjk8K2+VIUnpz3NfaIey/pZlO4I+rlClF5U2V0d97dpsPhPMnhXITggMUZG
	 cOuzUM6PrI8HtygX8Rr4gAMjV/CaAEIUTgYB8VYtibPIY8jxx4wVFWm+BDVV60IVMKVGm
	 B2JcCyrmDkr7zTYOCKhjKHCvcsI91HEECOxpUN5Uey/dOGngQevhuswoBwkQ85jEgp3Cf
	 oQ25q5eerLX1PJeRDOozAhb2llNkZYwU+VzpCAss13KlCc91voAcQApxM8HIPRrN2fdnA
	 I3C974be7cgssU5J9+ejxelAhLnlxyKRKp/T1id+4rv8nE87KYtnuiZ7SyA7aKX6dCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqcaLymH;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A6E606A32F
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 09:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88A6E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqcaLymH
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38692f62b22so3607312eec.0
        for <linux-sound@vger.kernel.org>; Sat, 05 Dec 2026 01:38:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796463498; x=1797068298; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yeuBeBcRTOOTOmZUfspdPCb1uST+O1xqJumUAtEYq+E=;
        b=JqcaLymHtfC+cYct/UajaEPFBLpdBuaiM9RdonumOHaeQqtYY2gB7nvyyb1pqNKzmi
         SrO/9UdPeQaP4DLHIP+5XkhYhOJ4IjF7ytwzTTbvO6t+8j/D0wwA/FlonFPabTxnnMvj
         BSDQtbcJbGBDfYvR91tNNLVxYIFRifY792aswQtBAIqdYgKRwBkx8iDmrvXiFr/g8fB9
         sFmLOWuoRlomrLkFeBl2BNGkM9Bio9NDUVsD8BA2JZBxpbCWvswr2G6m+gIzYt7Myxn6
         CPD49B3DLFlFZB0bFqvEYLuebf2juEPLe+TFiuagOmHSqwDlcMz4SGaQ8C1v/68JpoYE
         fhag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796463498; x=1797068298;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yeuBeBcRTOOTOmZUfspdPCb1uST+O1xqJumUAtEYq+E=;
        b=zV4MK1R/tOhX7fRuORv6mSazyJRQFRxba9qVpk8/WgtDjtQHpkpMnwmcgM7LNmXvrf
         4vhRDprnoBwEGZlxsjeylxq1dzrdXfiOoEqISSltaY5l8MWt0VXDCfNHAdiB3DYRaPHM
         p164c8ScEYMS2rFWFY4U8J+k0wOrx47hS1GOi0R1SdBv0DrSzwLboAzLh7JuUVrJwK0J
         GPb5V18wvS8xoFcMYVXHtiqWJDueMVR9wvRDY6pbDFfyOdxkgCDnCOvMrqUEJKaVfKf2
         1uogmtAiI4/TLAxalH14WMGzKRAGJYrZDnEr8vHXB2NknfWvdP0t2Uvwb8Bo0yVq1a0C
         czMw==
X-Gm-Message-State: AB4q+uGD66du5dGEgSoJGi4GR3HTOJyig3gkfAnuagVC+3BATnNVzsIn
	Ka7kpSMYIC4Im2p5X0Se+lEwGAGP0rPKXtt29OGEuk2lPySG7muCfyg6
X-Gm-Gg: AZFdTZdWGvy/YgUIBkw81j/2b8Z5ge3WHjf/M+PopNDNpM+KIbJ4uAWJT8LlHOmf1ka
	eCIRpomtiH6+ADiMpSvwsK4NWg1h5FlJQjFnGXChzVFQ5ujY+PhjqnBbHAp8d7o2WwGOk8y+cBA
	/Fet5/FW1y3t8k/RfNDMHcgA3E6P8fS1VbYY7RkPJH1XeZKA/2CcK0LwctQhvqVRqAVllPZ4B7Z
	F+pzcvhm0D4aDnNU8geHT9aS3VfBV3+xbCVWHbExz2OFn8frsc4sAyGhIUhGAkAbxKUih/OvOrT
	NIYYhs3+pBWIlUDO2PYRBIKBRvF9IqPbTbR3Q3Oa2Ix3vG7MTgdkYWSwruuzt7CgsQQ9C1OoqJs
	oUrP/TkxuyaByJ41iT1t7sOebXwRxFyrM1y/JI8j/dumuS9AYvUqWqqwMi6id2Yc1S+WQbGem4r
	eEuE81txHJQv/j/ucGdIrDIru74w+TRzp3gGBEOVegDvPRAlp3/0ueqntPo0XOvD/grdKNxwseZ
	F8+RStFMtvhEGvBVUVwZh5i1ZRCEZRxgRdiMmVa5IQO+xc7sdyA0APxD3v5jIXKHu1n9REDzz0Q
	Bywl7kd6s2ftbRX7UrIwz8R2UPUlaI21sZ+YX/WwgJ2U0d3E+94=
X-Received: by 2002:a05:7300:430b:b0:384:988d:6ec2 with SMTP id 5a478bee46e88-387521f68dfmr7178015eec.33.1796463498444;
        Sat, 05 Dec 2026 01:38:18 -0800 (PST)
Received: from localhost.localdomain ([103.178.204.68])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm16146640eec.9.2026.12.05.01.38.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:38:18 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: perex@perex.cz,
	tiwai@suse.de
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: hda: Validate codec address in get_response
Date: Sat,  5 Dec 2026 09:37:29 +0000
Message-ID: <20261205093729.3271-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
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

snd_hdac_bus_get_response() uses the codec address to access
the response array in the PIO and RIRB paths.

An invalid codec address can cause an out-of-bounds array
access. Add a check using snd_BUG_ON() and return -EINVAL
when the address is greater than or equal to HDA_MAX_CODECS.

This protects against invalid addresses passed by existing
callers as well as future callers, preventing access outside
the response array.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/hda/core/controller.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/hda/core/controller.c b/sound/hda/core/controller.c
index 3929dd195018..6f2baf3616ec 100644
--- a/sound/hda/core/controller.c
+++ b/sound/hda/core/controller.c
@@ -389,6 +389,10 @@ EXPORT_SYMBOL_GPL(snd_hdac_bus_send_cmd);
 int snd_hdac_bus_get_response(struct hdac_bus *bus, unsigned int addr,
 			      unsigned int *res)
 {
+
+	if (snd_BUG_ON(addr >= HDA_MAX_CODECS))
+		return -EINVAL;
+
 	if (bus->use_pio_for_commands)
 		return snd_hdac_bus_get_response_pio(bus, addr, res);
 
-- 
2.55.0

