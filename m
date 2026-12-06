Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575633;
	b=xPOeUHGxavfB2KQdjX4mItJnjw5NPJfMgefrq5GGVlT+3owZny2lcmRAIXETdS3wRlNN
	 SG/26ocS2UUWeyACrMaCIm4+PgF0L9HXlnhWtQQFwuyZuHq83zDqpmpQ2DJjbC+PJfm5J
	 c6g8wIUk5j4EWg6hRPw0NEisraZSkmmtynB0f2+v8v10kSRHOHD74i4wVBrBNtvTRRhKR
	 Eg8hlCad4HgLQPOc8TXryHkXlCh40nGpa8jIelC7CWI1hfGcA7Xts388y+wB0H4S/L9WM
	 8JmmpOK+yoBSkTG+lnycA1PuMo3EJKONtx87g9k9dE8P+nwQy4PCtNWnyHhrw7NlfRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LBve/whylm5G1ciLxYKdv1ACfT3u5I3pSRzJCfXkG0w=;
	b=cdd57B5sMn/kmj0cEeEYfNlmc42daLjExWHn+RaF63IS8K5hE7IEHAcMtz1cbi4k9WNw
	 mmeU3MNLjSeKeoekPX0O9+ncPkiVtRNclaz39aZzuPHTbdJESOtuYB0xa818ckWAnLxMW
	 7QTzStO/HdjVhxpIRvwvqlQlj7nCM3QMIM2UYw1TEz4Slok4c0AkZybosGdIs4Ojq8LNf
	 m8bOj2tIZoaqo4SPMra2c7fALTFCm2qob6M2ue5e0pLzxHxQrI53ri4oxetKGuc/HJDS/
	 uSxIMWpHsy0Thfq5AKmTsDp4kHPz+/19080iZHCF7yY8yJI/xhyQNZKmfP4PV9OQPNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWVYqda2;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240D460A2623
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 16:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 240D460A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWVYqda2
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-85ac281604dso1491955a34.0
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 08:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575632; x=1797180432; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LBve/whylm5G1ciLxYKdv1ACfT3u5I3pSRzJCfXkG0w=;
        b=NWVYqda2ZUJgLiwcM709Jp45Gcym9cIXJlkY/acIhstT1DxT+pi9Yw++rn3ed2yQBV
         AmtGpyRPTilN7KJC+M6nm55JD6sSV0QahdwVqG4LuovYFVdgxYCl6D7uQVKaCKonwEzy
         wnBwt2ENH7IbkSffRFuyKCIBn+2q3E0LSK5m8qGWlBbLSS4xhtaGa9NbKuyQzKemNgg+
         9Hy0SwHlvgfGU6eLDXRTLNoItjG76YsAkrHaOp1tSc13gu0GfFoV65exrMoTcvLsX8Qv
         nSSvJiDpr7/zxmRtYetBSVsqe8XLNsjbewbaLpkavFZWhhTUiZhSH8WYTNLN0bg7wtO0
         Wp1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575632; x=1797180432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LBve/whylm5G1ciLxYKdv1ACfT3u5I3pSRzJCfXkG0w=;
        b=HCuTKyoQqO6aBrejOhx6yH9FkgRJMOYU3MRVvfjQR/vO2TKSCJqWAkBuNJ/PjPrtPG
         s8MXG7zdAcNnmPxrGdUad2118qSn+mg7OvB7520s/fdwuz7KslFWsJVyysWIEconJlND
         vtLADQIlRM/aCBVufzpptexQH/OVKw0UiZMzc3rU/K8sa2mZBBPRuL+hbvIcNQgED2VC
         HvmFk+idRuK+NeHWgow+RVVzLaxGXNI5dxu/4jsYJKp6omwEVKniQhads81YCbhTGPZA
         PBfl+wvtpxX0asJSby+IOuLxtpMzcxJOgWvwIvaPDnmjs8ekrB1GcaVsmil4tTNEzG0o
         M/hw==
X-Forwarded-Encrypted: i=1; AL+hErHR00qBRwq4bExkSp00r+/ovlfm8Fm20XA6IhnZhHB/Gow23d15rkbYeKaT6/27lyeH1ByYUX35wQJJUQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+vgUd0PY0oXwq7xmvSYa1y6X7nT3bF/xiNNpK9EBRhu952n4kE
	KVExuJugbIpH2HyxPdtGxrraLnW0sN702hiFMfUsNlKRZ4jW6Gj8WKmz
X-Gm-Gg: AZFdTZfhgrdPXq6NRNQbsT1M8shKh38VMnasZmJYJyPmc4pOybu2jB/32b08fhFFWhI
	AIaH1PXwUc2G+PWSenVUvDttjdNGRnhdeo0MvRv8LGw1QbK7GqJscrPH/xXrsvSfkEYrnOF8Auh
	m/CxiSKJ3ARLdNjqOWTtUo2moir5vMR0L1pMh/IKaPJTR6b5w0BjU2pwrbrCtCg829KkI9GbRMX
	gLbK21NFpiUrBJQt///Oml9I/Nc68rhrXNB6iwKjISrizIFou4ITYRngKSwnDmMZAa4WoMaPYiU
	zuo8Iv5tO4aaKjD9pxx5+oHN2Aec3EX5IVAsFsvu1IP8gMVc6/8Zh0EZhE6qUPSphcwz9M/dt0w
	LWHLqRb366usxxOOAlZClVU+QON9Q3QyILgZ4T+/OIKL7Z1DPd6L/8Sg9XobfpjcXkb/rYn1EBc
	TokO2qcLEWFYawF0SMxuMMOGEqO2DPrGSDObiaNcOZR1/1NTuH6AEFIDK6/J9XmYBv3azE9jRsr
	cGI62Y2Ns35X0N9ZjZY20oy26PGUsVfuatVsVLzbXvrdgZacrN7qWSGb0YNpanPPXwiVeMdoYve
	2wqpkFVjrbWY4PqzJwf/dI+7H90E5aiw8U+HfqzyS8KEhg==
X-Received: by 2002:a05:6830:2e04:b0:862:c089:d886 with SMTP id 46e09a7af769-863f884aa57mr9257071a34.0.1796575631954;
        Sun, 06 Dec 2026 08:47:11 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.47.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:47:10 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 18/21] ALSA: usb-audio: Give the Audient iD14 MkI its own mixer map
Date: Sun,  6 Dec 2026 10:46:02 -0600
Message-ID: <20261206164605.3509988-19-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206164605.3509988-1-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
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

The iD14 MkI (2708:0002) and MkII (2708:0008) share audient_id14_map.
Later commits add MkI vendor controls that replace some of the generic
MkI controls. The MkII keeps the generic controls. Give the MkI its own
copy of the map.

No functional change.

Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_maps.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/sound/usb/mixer_maps.c b/sound/usb/mixer_maps.c
index 173bc218366f5..403c56acfcb89 100644
--- a/sound/usb/mixer_maps.c
+++ b/sound/usb/mixer_maps.c
@@ -540,6 +540,12 @@ static const struct usbmix_name_map audient_id14_map[] = {
 	{}
 };
 
+/* Audient iD14 MkI: model-specific control map. */
+static const struct usbmix_name_map audient_id14_mk1_map[] = {
+	{ 12, "Monitor Mix Playback" },	/* FU, partial coverage */
+	{}
+};
+
 /*
  * Audient iD24: feature unit 12 ("Speaker Playback Volume") sits in the
  * monitor-mixer branch and does not apply volume to all of its channels;
@@ -668,7 +674,7 @@ static const struct usbmix_ctl_map usbmix_ctl_maps[] = {
 	{
 		/* Audient iD14 MkI */
 		.id = USB_ID(0x2708, 0x0002),
-		.map = audient_id14_map,
+		.map = audient_id14_mk1_map,
 	},
 	{
 		/* Audient EVO4 MkI */
-- 
2.47.3

