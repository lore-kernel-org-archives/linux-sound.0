Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163006;
	b=BeNIteeokMoIfvJSthCs7WpZBZs1u4ZEyOu/03FUnBO2DTRrh4LtiSnFKcQ+Kon+DiO4
	 IUY+xbFToaptWSS/UdBas4w5zkHZoo7vBZS/72XmUBSvFVXVf5BqHoGzQKTNQLEPJTmF8
	 fYerpaRqpXbBQPqyG/6aUYwFaHjB5/XSVNi7CDX6iEDsc1QnGbLAUMAva724O83T2JVSw
	 a9mfxkA+EAwr5419a2ltGhA9FRTks0C8c7Sj0caKLyOYAAp7lajntlVdDEG433LFnfHHK
	 TUlX3fgD6i7C/WUT3JpTUHwbmwnrgwfOsN4ZatZVj66nsERT6Ynz10mr+6pNUIMmAlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=+cLUFJT0n6J1dac83XH51QHh08G/P9Fogd6OWnnb5x8=;
	b=x0fdmOdWhY0Fa8Z+JMvNFEmJ0ZaMSvHTqLrMg8gc5D40wQnobAlxkezxBiLt9uwfJiR+
	 pYoEM30He3Cv9/OykWSbm8riP1yz1sLUm4SUNihp8pwSc748zUDL/IBrY8H7ONc9AuaC9
	 NEoVxf2DFySJwcnyxJehcY66ZYghCHtfONvLKbIuyOl0bO/+LztB+88tit1+8RCvv3lp3
	 /pMvX6WGSnRKrcwXDQRpMvvArk9zoCHDGdwbiuWSWzzhUfuQvPJYmtfD6+xOEQFHXPA60
	 dTksrWETOmHhnKZvtUgHPIidbTTBuMy4OeIpHY75pJwzFHkkgSnheyvtMJbaMuL4hMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fja43dkX;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D185606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 22:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D185606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fja43dkX
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so10345708f8f.1
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 14:10:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796163004; x=1796767804; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+cLUFJT0n6J1dac83XH51QHh08G/P9Fogd6OWnnb5x8=;
        b=fja43dkXwTklVC/5x9uLqCJvCZp3YGLuxsBCjPOlBy563O2qrS90hPQ6CVH4lbowcv
         SEk51iC8A+h94D9yDq0Zx0ALJJvaG5Pm0+dTYlSiA9B2kM4QWIaPtY8dJOeZHtpBMd6/
         eHa95fIvvdT36fHCNV/DAIme/hJqTtumQCRhYwmEqBEakvUPDZx3ABdjHXB+HwPqieLM
         lIsozat56i2k7Yxc/zyzLnZCldIEbsxvd0vl27TBxTqVXfzRVJmncdMc1cXuKhfRzicW
         ljMhhx9jojohGgF/llGaj4e8kWaenC4XsV8AFOJXoWi/gC1wqhew10yOZZs6aGiU7ra5
         1qeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163004; x=1796767804;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+cLUFJT0n6J1dac83XH51QHh08G/P9Fogd6OWnnb5x8=;
        b=snG9at3sGj1b4894MnSQWwSslGIBw3Spw9mHRi+oL+8HcTBNJbv5gdbEq7Hj/zwaU5
         I9Rt8/PGy29ZCWTpEOXrNMsXYA7S2eTADIKxKJZtjtGf+p1ulaEEWxExdBTU8Tpo7Z/6
         lV1KsBzT2Y9NQMCU2p/tmcIk4s3Na0ss7iVTHRA32/8ysPC5dFUiGsGtNl918Io9u6/j
         8LLIAyO2Hw42Jdj9viJ2jkum4Nesod7PXXZn/iZehkh51/MdsG1WEfXvPZYbkF4ZkxeJ
         ai0VFe46LKb7wIxfu1LGtBotkEtQUkCKvDkWoxebkJDgmEtOlqRIqtulwZ7RLPWO5lvf
         yWkg==
X-Forwarded-Encrypted: i=1; AL+hErG78HubBFkFSl+5SinPiwK8pW2PTC1IWq35tnwV835xoo3isKcqgafNKoiXpT/y/srZ3TYr+MRm6xA04g==@vger.kernel.org
X-Gm-Message-State: APuU4Z845Yik00S+bo8D9/E8hxOP0P+HLuFOIxKQjylNO+Wp0PtG8e6+
	NJdKJss9CpnFK1/PIZIzLLlru5vN3u0blMzrgZtQy1WJzapEtThr4IuA/BppftjlpNQ=
X-Gm-Gg: AZFdTZcDOMFNLFJ7qVLQVUMriGiCYk8FTiA/++NJxWNoEKYVbXqwbS7oG/AlzM7xsdl
	KKyGqDfRujZFddNsleZEAXlHkpo18aperv5rw4RAHSlNvo/dNp79rRrWAKBbcjGZ77gddxNbiv2
	pXuslflzap2RJ8xHB5dqFUfQCXgrf5zBSHD2mE6r0JA3nJGmzmfLH08XLh3XdUNWPwmNZ6iqqrr
	pWWe9wdBiOATnZ5thk0AsXGO+HJjLU4n1sGb3BdHrYrTfRKXTi4YAbn01yeaLmze7u8mMbJPMLR
	bLnpEL4bHqye3E+u/sk6oslguXQaF/ABa6r0KGsvURIvjdq9TewiUhsrZ2sdnoAgLxZJERCEc2Z
	5avI04c0BrDkn+st6xpwlbnOGNKYTKTQDsTMk86zZUeDqkxPV9coKXufpfykCbSZTFGfHZP96m1
	7jKrQVgzplM659jARojeDhJDY/5frpm4ARtDMqqnwBbnDuoY1A0TPz9SV//ABpY3G+YOQbc3JvN
	Yh7PFZVdGHhNn9Mw9vMfCb0qmvF/aodnV6kiOlESDeFxgHpN6EuwUxdw/hGzMSduQvR0fIcPP+8
	gW9WqFGrTsgPhn65pEh3cFdQrjnO4oLCKA==
X-Received: by 2002:a05:6000:2689:b0:488:7dc6:4e9 with SMTP id ffacd0b85a97d-4abb0c5d752mr78598877f8f.10.1796163003777;
        Tue, 01 Dec 2026 14:10:03 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab69bf62f7sm72759980f8f.13.2026.12.01.14.10.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:10:03 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org
Subject: [PATCH] ASoC: soc-acpi: Don't include <linux/mod_devicetable.h>
Date: Tue,  1 Dec 2026 23:09:53 +0100
Message-ID: <20261201220953.2134843-2-u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=2587; i=u.kleine-koenig@baylibre.com; h=from:subject; bh=mZMG/yAlVrnOiMkhEU167lUyFzHXFtgICptF192xXs8=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrD0WxPSlcZsITlpEvHDvI4eUvc2bOixt5CxHoH UX8s9R3MLmJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaw9FsQAKCRCPgPtYfRL+ TkHUCACwehl0uSt8zjQd49NPm9aTRE8VLDwc/BGkxNH1ZFjpnx4D0MhEfsIPQL1sAQHjBOSur+j W4yx3ZkJAGdQ3AFl/OxBb0HpKdj+o/+7rdE94xhR0n9LWNIii+XcyeYmhCorUYFZCwxVK1XjXnE fdliVDcA8pVDrfUzYFqkZN3Jidn15bGVhw+DIhzcb4bWyemdzyC11+U3GGNbRDGEREIgIOZzVR3 /dSIZpK7m7eVZKtT8FVL81E9eaQmpul66VeygUwKrfs5H2u80dNiah6iaaZaEucX7OiDvCxCHiN wi3B3ytie/DhxVNuJSoawYWlwx/7S8FkEVMZW2nim6DuXwXN
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: quoted-printable

The consumers of <sound/soc-acpi.h> get a definition of all *_device_id
structures via <linux/mod_devicetable.h> despite only needing a handful
of them:

	$ git grep -Eho "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|auxi=
liary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device_=
id|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_mc=
_device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3c=
_device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_device=
_id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_devic=
e_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_ep=
f_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_d=
evice_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim_=
device_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_serv=
ice_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|vc=
hiq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device)=
_id|zorro_device_id|cpu_feature)\>" $(git grep -l sound/soc-acpi.h) include=
/sound/soc-acpi.h | sort | uniq -c
	      9 acpi_device_id
	      2 cpu_feature
	     73 dmi_system_id
	      1 of_device_id
	     25 pci_device_id
	     29 platform_device_id

struct acpi_device_id and struct of_device_id are already provided by
<linux/acpi.h>. For the others include the matching
<linux/device-id/*.h> and drop <linux/mod_devicetable.h>.

This brings us one step closer to the goal of removing
<linux/mod_devicetable.h>.

Signed-off-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>
---
Hello,

probably the added headers are not needed. However adding them is
conservative and ensures not to introduce build regressions. Can be
pushed down further at a later point in time.

Passes allmodconfig builds on arm64 and x86_64.

Best regards
Uwe

 include/sound/soc-acpi.h | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/include/sound/soc-acpi.h b/include/sound/soc-acpi.h
index 81b27778e27a..12643ab7bb91 100644
--- a/include/sound/soc-acpi.h
+++ b/include/sound/soc-acpi.h
@@ -8,7 +8,10 @@
=20
 #include <linux/stddef.h>
 #include <linux/acpi.h>
-#include <linux/mod_devicetable.h>
+#include <linux/device-id/cpu_feature.h>
+#include <linux/device-id/dmi.h>
+#include <linux/device-id/pci.h>
+#include <linux/device-id/platform.h>
 #include <linux/soundwire/sdw.h>
 #include <sound/soc.h>
=20

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
--=20
2.56.0.rc1

