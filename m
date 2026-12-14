Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247618;
	b=Wv0Fjmjt39WURwrSyT10oosdRPyhHOCuFi9ediU+Wa6qqpByAtKqTiopNR05KpUsf2sZ
	 DwuX76oS2PbogH9PvfD3Nw9VC9xtaPvBO/XlQ/C2vxxtUsv+kom0eB0gX5f5dhra/eY3q
	 PFU0+qQEtc/F0cXsFk+QIIvbxGLVioniZT/UGQ0pxGKJsfRvLlHpOGtnq6yKxCSYjM1cF
	 HSYXltOYLDW6bYrN1Z73VFirBOHk+lA/zNWbwAv5BxENqYs6o/oVqUb2F8ZkfS1wQDCy/
	 WE3KlBlYenqWbQ6dSX8CUDeeOMC0PCOfiaLRLTe1RQWFESXHju0O9fP0xZPVUTLgbFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ma6x/SWauuumC9xe9LLC83yH2efmh5r0W6zlAj2MY8g=;
	b=KU4AR2f/bJDpBRwbETYdbihhy0D7+7FkfwDqFlhVrtLPa/0SHBEx+MybMyVOJHvDeb+z
	 dO2K0ZdH0c3FGxz1z1VmO/8btGoBNm9Rzm0tqu0j8JrRjUJ1s7kHmPDrv1MPgERY6/2lU
	 8kWnprR2CirNqfo9988s8DABavGYn/qYg/dlyrI2vEfBKWgsjtW+4edWb2HNngzhHCW6c
	 hGfv3yYKJexlnOUkb5+f5FRjnv33V/wznFfvD258WKrztxFABE6qv7xsOfN5IvVGIoXkU
	 3gUsFsL8o7fA4IiXPSeBd9sOqsID1Ra2/CnptTAwHsADSHoqmq/PYHfBHxS6eyeaGqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oG5IbqQy;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B40606A684
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 11:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67B40606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oG5IbqQy
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso1550807b3a.3
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 03:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247617; x=1797852417; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ma6x/SWauuumC9xe9LLC83yH2efmh5r0W6zlAj2MY8g=;
        b=oG5IbqQygNzltUUQCueLHSpyfiekVCMuQZEGEVViZilIThBS2ic5mjDkIa9FgbiPbU
         3/AlCexzw1LX/ZGQBiLlXFmJs1hAa0zh5gZRnhqkDYPQmi2WQzfrHqFuWetNNISdnYOK
         EN10uiGO9KinEcyK+Ex7lwErCS4kSLvQ0jyxlZftQEaYdC5AAlW7uvkEdvsQIkKLWcUC
         8vHb8bs8biLXlDSpmj+2xBiwoiik2zOE4EDdKcibVWcsfpLqzSB7gIsPfzLVJl02Sf9V
         vSWFWUP7PQgTPJnCr02bywibAgJ5UCAbFmZ3wj7GWw+gaUaPRYnx7u+g/Xea5jgPvOP1
         fJGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247617; x=1797852417;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ma6x/SWauuumC9xe9LLC83yH2efmh5r0W6zlAj2MY8g=;
        b=QMDxxfbxupUcDm7XJacXgraIFZvSAmTXBz9a3xOKooNRXahEPZkgZ4K2Pcbiozs5B/
         W+paAyBTGfoYxcL+VWcYYVEhND/x/bLNTVE2heuymQcYFF+j8PN85IpKj07L01YPmAOR
         U0oAKlWPhQUDCybp+FOk+vg370QVlKJKtmCZ/IkOHa0g55YtsFARbya6bU45svIdH/7w
         lWt+rVSA6orfxGhnrAtjZBdanDxrnt9LOE+CDirZCvEzm4HCp+5F/Xjg8Sy/DtQOCWzf
         9+50Zhn8M6mHKDmDOU/9m1TdZy59brkcssXJC+x0nYecmK32gscjT9Xm45ajNuQ8lB+1
         w/8Q==
X-Forwarded-Encrypted: i=1; AL+hErGhsk62EpvSibiCSHhjCfnYigB2cQr+FMfgiqpUC2uc0u9SMiv8dWwtWYMvOFx0UbUJEllKvfuEVEckVQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/SSeJaf7YtRJJd/kcBo1IvMlUFSk7P5r8un1L3DsYaTLcmkOjR
	tS5AZkEF8RIV2H2q78ACUv03zBM1o+Bt3qetVRfkUzgiLzBARm5P4Zx3
X-Gm-Gg: AZFdTZeXbPxBLazH9exhfpJbHHOeKHoXYXRvwXWGZNmu6ThUQ+Vk08QLaMt4SOh/HPr
	OHH7Dpl6TjSN49YdZO/Wyjmr+Hu0Omgbsyj+JfV+G9XzwqtLul5DtcMwGAm9eqBfq9rh/1FwBpz
	PHaGsxC+kiEgT8VjWZsAw17s8RGk8dHpkZlFdZxaIlhNCd7OKomWPyLzfMfayuGbbi3DODuDmyJ
	uICa6wv5vLq6d+62oU7G8ZFnEWhHeI2HmxK0GhRm1x9PRADUMWolTSHum49ebUc9rT0bCryHA6d
	qO2SP8AgHgYweHg0fj0GLog19v+SrPIKwnme1r1jyjRr+1jTAZO54/Bon4Y5mvWMhbg/csaRYY6
	N8H0RsYha2EHIpJ2HOwcwo2B159kViMDNdUL5eR6oYp8+biUY3jXn26iWFw+uL5Jdh09FPBoys1
	qAWCx3pyi82hGdJMHaY3GxxockB4TP8gU+xFLjGkp6pY9YCsEjIMf04kVzatECrvA3ItDdrAzSi
	hkd3gN6i7HRY6zYREDVN197PlbyShpDJAaF/ej9WXHLyo350guY6wowVx3sKXX6H0Isbts4JVxN
	8Z3gyyEnxpnps+/4AzsxYwvHrzUCVOUnLpKa3CGcvJBd4SjvWkFbYzixu+gEvBD/vbinBiIHCOZ
	Wa0/TTxBXweN+Ges6KdFRdx9upJpcM7EPaO1oTh5ps7zoY3JQ4nUel64dL+rpndX33J4=
X-Received: by 2002:a05:6a00:4507:b0:886:46c:8a1f with SMTP id d2e1a72fcca58-8e983f2ea97mr5017324b3a.35.1797247616765;
        Mon, 14 Dec 2026 03:26:56 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff814sm3356527b3a.8.2026.12.14.03.26.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:26:56 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/3] ASoC: rockchip: rockchip_sai: Runtime PM and IRQ probe cleanups
Date: Mon, 14 Dec 2026 18:26:37 +0700
Message-ID: <20261214112640.532744-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all, 

This series cleans up runtime PM and IRQ handling in rockchip_sai and has
been tested on a Rockchip RK3576 ArmSoM Sige5 board:
 - Acquire a runtime PM reference in the IRQ handler while the device is 
   active.
 - Enable runtime PM earlier in probe and use a devm action for suspend 
   cleanup.
 - Propagate negative error codes other than -ENXIO from 
   platform_get_irq_optional().

Best regards, 
Phuc


bui duc phuc (3):
  ASoC: rockchip: rockchip_sai: Hold a runtime PM reference in IRQ
    handlers
  ASoC: rockchip: rockchip_sai: Enable runtime PM earlier in probe
  ASoC: rockchip: rockchip_sai: Propagate optional IRQ lookup errors

 sound/soc/rockchip/rockchip_sai.c | 118 ++++++++++++++----------------
 1 file changed, 55 insertions(+), 63 deletions(-)

-- 
2.43.0

