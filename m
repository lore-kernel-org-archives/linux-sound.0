Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317698;
	b=LbMK8kTw31AtXdYBVtmlMzblW5hXLEIpBUYj5u21Xh2aYiBE2EQ0/ZSYcHyZtDhOSH6S
	 E/8DRLbVz2z0ko7r4sulu4zcBjk6NXxBB1lAQ5urD3/M++qs6DVtcti+M2LeU8iHE8BMg
	 Xd7x73/uS++ZvnOYnRESjXPJL05+b47Pir1sTQzVjuCrern5Y2e3lZ191npSwMBAOO8Vf
	 Cpzu3TEAUCkZz/PTYGDTd3/OUZYAJ2YjR3z0bJ+xAKInuoBQrPZW4EIWVgZpw1LIUbBYu
	 1javf+JBj4p+DLptZ2fHkQT9fLAGSiLg9UvO6dwArxfg9j44cfajVSGwe3FsjOjzhww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IJpv+0EOPdAYLuaatL4xU0cVnWKhxNr+EIASDErnV5c=;
	b=zu12f+kCC6/Z5Z06lamSiWrlXPic1O5DrLa3ikVA9PGqHANdIm3oTMxfFZt1qMLqV2AW
	 RTz2m03e46G4a7m9N7KRjJYrN83CPXGug+4IJmU5b7LfQptIjyK5+HjvHB2r0WH0wjmIf
	 PDNILg6Bg4nb2C8yw9sxRqXYLkYozLm1W0W+i1XWVjh3LOgKpVPrxjcWvA2XKYBSllrAt
	 eiM6OgetHqt8sPYCYWQuxFxo3e2PfPM5/VZtvltssiyOkELKHLpo30WWNISFdytZb6RzS
	 Y2lDTREwvSRP8E+bu7jZKrQCvXkwMMuKQrK123xSdROv2bvVmnkPxn/0P8/0MhSme+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tByQKwM6;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D711606A335
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 17:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D711606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tByQKwM6
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1aefd1bf74aso13315c88.1
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 09:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796317697; x=1796922497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IJpv+0EOPdAYLuaatL4xU0cVnWKhxNr+EIASDErnV5c=;
        b=tByQKwM6ltAt/fX3u/UvVMMCHqvdb2eCq2M1F2xinhafHwehwtwXbsdtmyMhMuFPkH
         0KW3TcOOcAMV4CzyX2cWDJVe5dN4NQ1MZb7ezwpT7E0MAFGtBcZ8OCpZo8V1FJTwclx/
         HP1hz4MhUqavEsHeBOukPgu45Ak2nQVUlU5rmysJ02D6ZbdG2cnM5IlnRDIzSMIqU/Uk
         +h3VYwP0PQZfUUxF8qMvb0rFYd6zlarsdhszcbJ/hRTqaCc49vfAoY4U931ypafe5i8i
         SRRrXsmWdQqbyvFtJCjp5kcX1reXiZfns0sgIafYXJykns4mLrnium8Qkx02VnDUAe/U
         8EFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317697; x=1796922497;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IJpv+0EOPdAYLuaatL4xU0cVnWKhxNr+EIASDErnV5c=;
        b=sXkZtawC4kxRHU1LTgr7anpu/ikTyJxRZVoLSU3bQZRMsuuCgAGRpvIDbt3D+nyla+
         ojVETV376s2RdWh61I+P0XIrTMSaq6cEAQZ142qZhsl+ghERbdm8O7TiR1xAW0VT7rSO
         f70Xcgq4k56GzKHvVyYwfkW99j0DogWHzXkZFQVSEL2vwXUaRX8uwJ8pPaNW144wHyIE
         T2QGH2dA4tJ93OWOYHMZ4VYmkAMwbX47kn8zcwgk7g4FORu80ORJu7F8U3ASH7/HhMrZ
         X5tc9hp8Jribv6T0GGA1kmc/enXlPvJseK/vwk//Rfw893sVZ0frOb8io91wZDhzEkIH
         4JvQ==
X-Gm-Message-State: APuU4Z/YjuRsbelN883Oa3i6SkNzQby4tzIJGHNr5L251vcUKzFv8h2W
	QCO7/dh8hLFTxsfmT+yRDWEpab6EefSdPhKelB5Szo26LHI/BJsMWd9Q
X-Gm-Gg: AZFdTZcs8iod3ScNoReERtdjZq9iIt7RefgXKzFTMSN8u5BT/nctoyi3qd/tVG/Tgte
	vPsGfr4WixyTgU0jOynJ4TPg5dczmYm1AK56PCRSZRLqF3ws/8gNF9KaSgVD0drbnmvcRZfpB6h
	aWnNLkXqbe861vnblp1Ur3OVQURpsgnZdRGpJHRG9FG+NL2qMfGRLkut3GmbrCQOOUrp0/VMsI1
	/NwDXJ5VKo/WKQ9RQB1071bOONPS6RIqCw41TbyvfbN4ZAU4tJLwE3Awbg35Ya5Q0pK7d4TLKtK
	zhyUpBLhiz3qSXl2op6FOhwi+9ccBiQ2MwdhwFpVWORx+0AEoxG7EqPuUhp/C3qXnpruT/MUMlT
	rMTDzZaBIxa3ax3tmdryFY7P2KBNk36B2S+a8AvokLALD4zd3SLDHw4x78uqfTKGuml9s2aujvH
	OcwdiHPynIuV2l+ojuXPUxI92nyKsNHs3Xfl3RXjOb5PhRMtRE9FJwoeLrIbGCc6HoMTbsYEWrg
	g5VlXGYkNnvl8omNfozU/yS1+IZIklM9MQpqK2nKCXyc+KTRDflmDa/LlIHBb8nLemrA5sSiDUk
	yn6fB2ll8IcQKyFBhiJbWgy5Ln+SJe/bbtQnz8+/Vbq8k8a/W0mlAaQ71u5bt/dzVaKtnNaV4A=
	=
X-Received: by 2002:a05:7022:b194:10b0:1b5:d0f7:1ab3 with SMTP id a92af1059eb24-1b5d0f71b38mr1588015c88.1.1796317696932;
        Thu, 03 Dec 2026 09:08:16 -0800 (PST)
Received: from localhost.localdomain ([103.149.158.169])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm123486453c88.6.2026.12.03.09.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:08:16 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: perex@perex.cz,
	tiwai@suse.de,
	lgirdwood@gmail.com,
	broonie@kernel.org
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH 0/3] ALSA: hda: Separate codec read status from response
Date: Thu,  3 Dec 2026 17:04:59 +0000
Message-ID: <20261203170741.3873-1-sreekuttan2156239@gmail.com>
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

Hi,

This series improves error handling in the HDA codec command and read
APIs.

Currently, snd_hdac_make_cmd() returns an unsigned int and uses -1 to
indicate an invalid command. Since -1 is converted to 0xffffffff,
which can also represent a valid encoded HDA command, callers cannot
reliably distinguish an error from a valid command.

This series changes snd_hdac_make_cmd() to return an integer status
and provide the encoded command through an output parameter. It also
updates snd_hdac_codec_read() to return an integer status and provide
the codec response through an output parameter.

The affected callers in the HDA core and ASoC HDMI codec driver are
updated to use the new API and handle errors appropriately.

Patch overview:

1. ALSA: hda: core: Fix command creation error handling
2. ALSA: hda: hdmi_chmap: Update HDMI channel map codec read callers
3. ASoC: codecs: hdac_hdmi: Update codec read API callers

Patches 2 and 3 depend on the API changes introduced in patch 1.

Please let me know if any changes are needed.

Thanks,
Sreeraj

Sreeraj S Kurup (3):
  ALSA: hda: core: Fix command creation error handling
  ALSA: hda: hdmi_chmap: Update HDMI channel map codec read callers
  ASoC: codecs: hdac_hdmi: Update codec read API callers

 include/sound/hdaudio.h      |  2 +-
 sound/hda/core/device.c      | 69 ++++++++++++++++++++++++----------
 sound/hda/core/hdmi_chmap.c  | 30 ++++++++++++---
 sound/soc/codecs/hdac_hdmi.c | 72 +++++++++++++++++++++++-------------
 4 files changed, 123 insertions(+), 50 deletions(-)

-- 
2.55.0

