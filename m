Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041800;
	b=Sn0ePWvV6L9woKZnxwqstIjAI0OJFzvU7bdU4dgeCMhqnLWZa0itD8mx3CHFdT7G39a/
	 JJt7eenRoJDq/52sOH2VTt9xd1owVIc5XDTHTsJJ3/aoYALxm7oahFANO2CSM9wzOrP72
	 30QNvf88Cv0Vc14wqgthTyyqZOyMWvn7K0TjE6y2m/8AbDA0zDGHflSdDGwt67fS+SKuy
	 1W4o6nZ5Shv+dQvTACObSXP6fWcXLZj+TnpeGn54dVzc7xaCqTT0hOpaN9UXFAtdiXe+4
	 1e05p9p0mw/zrQG6z4LTOpXibgYTZuJXW5q2/yztM9XocdyRp6EGMgnGjPpLm/HaD0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041800;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=sGwvt5xnkSr0Zw4xSvdT6wDCmKa5TgJa1vJXtBEIf9s=;
	b=WnJU6gO2H+hRpx1dFGdPKCzsgPYEGMaQpyTEqDPAM7L0wRQ+JNcEbrpAv7jNgsz76oAf
	 NZp1PdeFceI5rk/3mEp90YA1UN0/9HanKV7XHp+q1MHRp9LJJbuEjEPRhQsiNL/Sx2hzC
	 6yOJF2Fl0AEAJJKOcSWCSuPmcH5h0kHg+JvBa/aIYLqVwtX5Taj5Vqut46VFlxwuR6SxP
	 BCzI4RlofM2jGwQ7toFn+fIADjfSZ6obCj4Dui9AvGW/9j0stfF7pMvs06lT/8H7IeG3M
	 Vy32RTCMlnqqA9/0uj5Ursvz6nUtAQq6/y6fF2+YrN3svc+F0U5TQU2ZsYwoPtE+geQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=df6O7IXf;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 173C3606A327;
	Mon, 30 Nov 2026 12:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 173C3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=df6O7IXf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=sG
	wvt5xnkSr0Zw4xSvdT6wDCmKa5TgJa1vJXtBEIf9s=; b=df6O7IXfFhERq6DFFu
	1N4a8bzMA7gc1jcY1btwx8EX+ZDIjnYtiZ23nl37j8zKNa2f0chJqEElsfsMx27H
	uEHHpf/Ht9ImfDzpr2C3Fr0VGtlL1AmEscNu2Bd2OOHOdljUr1Hvi0beW9Dn/XVK
	HSlwhQhUclKzH6VZp16m7B1T0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3l38ibA1rj2YdLg--.18842S2;
	Mon, 30 Nov 2026 20:29:22 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	linux-sound@vger.kernel.org,
	broonie@kernel.org,
	arnd@arndb.de,
	peter.ujfalusi@linux.intel.com,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] soundwire: intel: constrain the optional BPT dependency
Date: Mon, 30 Nov 2026 20:29:19 +0800
Message-ID: <20261130122919.71184-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wD3l38ibA1rj2YdLg--.18842S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WFyfZFy5GryxJFy7Ww43trb_yoW8Ww4UpF
	s2gFW8ur9rJF1jyr4DAa4I9FyrJ39IyrW29ry2gw1UZF4YvFy8X3yqqr1UKFyDAFs5Crya
	gF95Ww4DZan8ZwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUUnYrUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gJBCmsNbCLaOAAA3t

intel_ace2x.c calls the HDA SoundWire BPT helpers when the BPT
provider is enabled. SOUNDWIRE_INTEL can be selected independently
of the SOF platform drivers, so SOUNDWIRE_INTEL=y with
SND_SOC_SOF_HDA_GENERIC=m can still leave SND_SOF_SOF_HDA_SDW_BPT=m.
The IS_ENABLED() declarations then produce unresolved hda_sdw_bpt_*
references from built-in code.

The existing SOF selections handle their own selection paths but do
not constrain an independently enabled SoundWire driver. Add the
optional dependency on the BPT provider, as already done for HDA
MLINK. Leave the BPT-disabled configuration using the existing
stubs.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 4c1ce9f37d8a ("soundwire: intel_ace2x: add BPT send_async/wait callbacks")
Link: https://lore.kernel.org/all/20260611132310.137688-2-arnd@kernel.org/
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/soundwire/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soundwire/Kconfig b/drivers/soundwire/Kconfig
index 196a7da..99f23b4 100644
--- a/drivers/soundwire/Kconfig
+++ b/drivers/soundwire/Kconfig
@@ -41,6 +41,7 @@ config SOUNDWIRE_INTEL
 	depends on ACPI && SND_SOC
 	depends on SND_SOC_SOF_HDA_MLINK || !SND_SOC_SOF_HDA_MLINK
 	depends on SND_HDA_CORE || !SND_HDA_ALIGNED_MMIO
+	depends on SND_SOF_SOF_HDA_SDW_BPT || !SND_SOF_SOF_HDA_SDW_BPT
 	help
 	  SoundWire Intel Master driver.
 	  If you have an Intel platform which has a SoundWire Master then

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

