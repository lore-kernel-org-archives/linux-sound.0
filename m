Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798186415;
	b=g1h62pRKl8iaZsGQFEx5QBy54yErF+JlPm0zSgvDviV9h9zZrs9UsyfIxkFRcA0JXTER
	 ROhSazdmQA6rOSGqxZoUBbCQGRtOR2ybJnHKZyFbaNUTRdjxYci6i/wS50Ig4007pQXLG
	 jGqDPsCPDwWpgLtF/HiHGml1aGIeez+ThDBxeBIwtyo3SdpjtmO0MUneltXm8jlqHPqna
	 Nl809hmi9wrzikdo7w7KSAEB3hTyLs1L09Dk9GgRqJdblKSkIWSxduueys3KYF4S/+0rR
	 OYI61c6623qCV4UiuQLzgGRPBdj1Mv9q86XuIo0JCHtla3HpYOoKAb5NnbG/EuSS9Xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=xxdm9KoSKDX6sa5bu9+tNXqj5UuP4Gyx2QCFzIs7E5c=;
	b=S0mtl61Mu0G8AaR13piIGujXjVmIpPv3DfJRQc2iPukV4nNyUAFxaup6Uws3YpZubxt5
	 1DEBNmOVpdGJnoytAr5RtN04DOwHYQGh0D9hA0UP1qZt1X/ZVsnS9ph+ihemWVRkaxAu4
	 /MdBGggks6QGF/hP8FC7KAm7IxVGykkXRM6bdMwNoITtLT8Ge+8yjkvBFkyIOAZNK4HKF
	 gcWo+tmAMNVTMDzDy6wCaDSnw2HZUc9aKnHIEBtLUBxwNZu5oJkeif8Ez/GOmVs2BJeZL
	 7tpheDgiL+pltUDENOPjw7jn4wmkXjgzBx5hMAB6k2FvY+DmgpKkaAZ1CMXCvjPoF8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+hUwiaB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE973606A31F
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 08:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE973606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+hUwiaB
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-681ead3b7d8so2992698d50.3
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 00:13:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798186414; cv=none;
        d=google.com; s=arc-20260327;
        b=Hp0I9/+PkIlom2jcknPJp3EAJSAbEHAnamK3GsZlP/ENSrf7wawxV24nsyRgn1uPVv
         9BKdpe0IM5KMuhCBhLb0EnKQNeOtQvfqY2fugSIdRShKI2hHqY5VcgNTm9WBY27Pja6f
         Qe5e+Dlujv34cFYX8+s9RMM93JKF5zW6pbDKh79JtB4uhVDpBDiQ6O3usUHgdKBQ/Ghb
         0VO80di8SgJc41g0Rj5Ffk0UIB8/d+gHNd8FB5Od9b4o2HMll0Z9HzK00u/PkHn+xxVg
         tTbFjEcfyt38NWxiBOm4wuKvdxiLpjojkAQZ1AQZiKTacbehqXlWoVrRID/83psgCBfa
         aEzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=xxdm9KoSKDX6sa5bu9+tNXqj5UuP4Gyx2QCFzIs7E5c=;
        fh=F9yxh7akCzdkImB/PIFpFwfTpoaHLf8G4X6tB+7l+go=;
        b=glzJA45oDIyeaiUKsPAafMW4Tdd895rh5ZNYpdgSa4FrVsUTskRWWfJG0ADNWrek2j
         NTuyU5VjGyBtjRBh/Ndt8a/B1czWn534Eugd/5YOSWplKYgPp4KYwz8n3/EidK0guOrU
         dX2PF2Eps7bgX5EQeRCtUHK4I7EOaGX7Sjw1P3YKK9qJwtE57eZ8jOkNp4R6qoNKKZoP
         5c361dEgqFyvW82uOoAuwig/t8GSP55DTj596NiwP8h26LkSwS9sms0Cn3KoVwbrMOPq
         1BEox6S6I7mjJerH6BSv8u8c4UAl03j5bMRkwm3O0LufZFeX7xR4+bD1804duoPPdaCx
         87ww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798186414; x=1798791214; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xxdm9KoSKDX6sa5bu9+tNXqj5UuP4Gyx2QCFzIs7E5c=;
        b=X+hUwiaB9IYJ57jTDCWIkSFDYHkdsQPi/cOOLZJ//ei1LZFnxSsx5SsL8rMuMtLIyk
         wsxB6O4hFTt5O5drI/1ppXwCpgQlCWCzXzIZPazVlk8lOw5qjGSAs29lT5b9qQ1/isko
         BodawGc6I4BlhkxwMPqXzSlR3GAYCUT8aZhryaG5qQnh6Mc45WEzUJMTB3wV9JoDmqnZ
         wvMqvIh/j/kMjbohpHYre10vTpTGNQtlOt+3U5ImDi+uzIWiQJ4DgcOPqmK1EF6uYPQg
         5hHNaeneu+lTFQ8/GCFox4jOJ0Jg7opHtHgNRAKfLIj9zzH97gcAuFH6qhyOT6cbOLjB
         z7Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186414; x=1798791214;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xxdm9KoSKDX6sa5bu9+tNXqj5UuP4Gyx2QCFzIs7E5c=;
        b=LYp+QVCDky+kg1TIGbaCtZZkqcpRJh5QptoX1O7X6EcQ040wslLQND3llUfrc2tqEy
         AstfMSfs1nf0smXU/TohMZ5bgjna0OGCZg2TJGg1qF78pZxYNP/GnWc5i1rQ3aqMqsaD
         U5NxsnvlSf4jUwItXgDNR08ChKaLg3jHvNFv0g7QcFRHIjcF4GZKe8d9yg6+jwqFayJ7
         Aolyy9eO89JnJt2DPGLGtFrMGqEGfKMTdWlKi/vh+pIwZiZgIRB4kMrQKUX7eSqmR/Qp
         LdFiXg8OuXWedhM1QfcoDkvpBVNotrbjVq5LNBkuC2CVsPxl+Jsx0z0V8LmN5eKzlC5a
         SBdg==
X-Gm-Message-State: AB4q+uH1FaW7vZHssHo4U4i+WtvgM8b7CFsz6l49odoC4jXuJ/4hPAzz
	EJtGlYe1m6Hkbvi1sDR5fbFHoRfrxaPyqmWJ/XnyHL2sbjBhY3vLgGi6d1xOVu/LO72wLW0hefb
	EpVcA5nC4DjA1EM9QscQ21Q+wXXA5ns4=
X-Gm-Gg: AZFdTZdejNBZ7eXBG+YRkGHjglSAyP0xFsfaDPgSaCViHgX4n80p1FRyXhZKuFn/7vR
	LQyn/mlPzEt6ck9zhnSCVXxgMkx1/E6vDeNfjIw8Ro5v/4wbvkUY/nQUG35hJqMKNu3nZpTqtJ+
	wg9Xaxn1FaHQgvIMneGPNuKfRmD0jAb0z/gRHC3U+0Uk507keHjd/aaFpsdSjNONRS5OFMFvXAX
	MDiWvkkhBFKtZEAkckR49i8JellwP7zPUPTDRLzDSKr8i2uSavtn6EGh0rAgc69Ko7K0dY60SSx
	J3xaB16wURo39M3t7uWUxkwBmt7demGHogTgvgVLkD/gCx6mKjj/kf18LBJmicUqSY6sItjQ2YA
	cXccvozyTjtyVgsr8CtXgnIC8tkfmYsbzTotr4EPu8KHzxIlBnunuyAzq5Rc=
X-Received: by 2002:a05:690e:130d:b0:680:cc34:5325 with SMTP id
 956f58d0204a3-6820eb21961mr2892376d50.55.1798186413734; Fri, 25 Dec 2026
 00:13:33 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 25 Dec 2026 00:13:32 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc0ZKz6V2Tuojpj6Q1bMx+K=E94g-idgoEg+W0Age5gUog@mail.gmail.com>
References: <CA+gYdc0ZKz6V2Tuojpj6Q1bMx+K=E94g-idgoEg+W0Age5gUog@mail.gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 00:13:32 -0800
X-Gm-Features: Aa3M54quUdexPA-FtDXu3RSj0JvRfXToeltnoyVU9pDg8BE-XPGIR1kbD9E_tnQ
Message-ID: <CA+gYdc2R0grbZtjg3X7n6YnrqvNt0EyF5wBYhwN4e75oc6idSQ@mail.gmail.com>
Subject: [PATCH v6 4/5] ASoC: amd: yc: refuse the ACP function when no DMIC is wired
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

An ACP6x function is present on every Yellow Carp platform, including
boards where nothing is wired behind it: no DMIC array, no I2S codec
and no SoundWire peripheral.  Firmware does not say so.  The ACPI node
carries no consumer description, and the _WOV method on some boards is
a template that unconditionally returns 1, so the driver cannot tell
"present" from "used".

There is no reason to initialize a block that no one consumes.  The
HDA reset timeouts seen with the function bound on the boards below
have a separate cause: an _PS0 race between the ACP and HDA functions
in firmware, which is being fixed in the PCI core by disabling async
suspend for the pair:

  https://lore.kernel.org/r/20261016135042.44914-1-diogogsousa@gmail.com

Refuse the device instead, so that nothing is enabled, mapped or
initialized and no register in the shared clock domain is written.  The
PCI core suspends the function after the failed probe, which leaves it
in the state firmware configured.  Boards in the list keep binding and
registering the DMIC card as before.

Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/5529
Tested on a MECHREVO JIAOLONG (rev 0x62): two s2idle cycles, no CORB
errors, onboard HDA and playback unaffected.

Signed-off-by: MuXian Chen <a18165943161@gmail.com>
---
 sound/soc/amd/yc/pci-acp6x.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index 943ab3e304fb..01c2b2a3ca04 100644
--- a/sound/soc/amd/yc/pci-acp6x.c
+++ b/sound/soc/amd/yc/pci-acp6x.c
@@ -181,6 +181,17 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 	}
 	has_dmic = snd_acp6x_platform_has_dmic(pci);

+	if (!has_dmic) {
+		/*
+		 * Nothing consumes the ACP on this board: no DMIC array, no
+		 * I2S codec, no SoundWire peripheral.  Binding the function
+		 * would only invite acp6x_init() and the shared clock gating
+		 * in acp6x_deinit(), so decline the device instead.
+		 */
+		dev_info(&pci->dev, "no ACP consumer, not binding\n");
+		return -ENODEV;
+	}
+
 	if (pci_enable_device(pci)) {
 		dev_err(&pci->dev, "pci_enable_device failed\n");
 		return -ENODEV;
-- 
2.98.0
