Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735967;
	b=0G1QPTLYE7hxPaATm8p2OudfntJ6iuuNNOCeco5O6dWSp09TvWLTWsih+WbkIrTlcoPE
	 89+XacgTsu/KSvJDG5jFAXGei5YwPjcoKeN9120xJa5hE7hS838oWKDIqyBORfGj7cci5
	 PDCAHKdAOdsC/m2tTGm77vchrrwbLZD3PxOVnyMZ2nFRHPgP5ms48CARjw9Sr+q4nL0RI
	 iYWQXca9BZMbDY2qS7MB9ZRIutddk3Y9Ir8oeBWymoTgDOJbfWA/lwlhaTyF2F9tm0+Ed
	 BZas6iK80flBtnWXu9uerQ4RD59XmGfBkgBQhoQ2OK5mWExwl4owB/Hp7a1E5cmc2LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735967;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=9CzCtia7+DQuhmHHSYkb7aU0AeC74HTdRfEkk5Re9MI=;
	b=hgwDz2EudAb4P3k3d2Ljf2AalM2UwN0Dk0TL93N6KZ5K8j420J3Q1IkMOIaDR0B2KQH1
	 s90L6Tf2TC4+j8d8Et6/BlKXSRml5fZAeS/EYsHsrE9yzdwq0mucfNO+aQSa6acuNYTm4
	 Ce/Yyyg3mpi3q86arJUhypwa/RYt1pHg5gdWIEWM46wPUkY3fvo/KqlVp+IhptQ52ojYJ
	 OyzcsvV+hbAMiOeAMdWTst0fYjQPY/ZfusNyfka3mtuWUTUCnyUaTRokAB0PEK9niiv6a
	 l0AQaP1HN94fpJQAbnUXKLLx9msnzsCje+mznoQBrZCMYTkdgMMmR07NCTzjYmlhkyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=u4vqQbeB;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9270606A339;
	Sun, 20 Dec 2026 03:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9270606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=u4vqQbeB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=9CzCtia7+D
	QuhmHHSYkb7aU0AeC74HTdRfEkk5Re9MI=; b=u4vqQbeBqQjE2rBamZgkVrRi/4
	osBIq7SlGodBEGL2qcZWi36o/TFWwZ3kCm2U8eTnUwK1wmrP3pXRq1lyfm8YPOqC
	77EgkDX+iygpprHTzP3TpaUwuRQOeIsHHEazcyV8fKodC2nd7LW+A9NxcoRt6STR
	p9dvQqL+SVwvdMm2w=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgC3KS4ORidrTKR_AQ--.4663S2;
	Sun, 20 Dec 2026 11:05:50 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: broonie@kernel.org
Cc: marco_giunta@outlook.it,
	lgirdwood@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 00/11] ASoC: aw88461: fixes and cleanups on top of the applied series
Date: Sun, 20 Dec 2026 11:05:39 +0800
Message-ID: <20261220030550.1032198-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:3pYKCgC3KS4ORidrTKR_AQ--.4663S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJFy7AFWUGFWxCFWUCF45Wrg_yoW5XFW3pF
	Zagas0gr4qgFyUCwn3Ar1xAa4F93y7Jas8G34Dta4fA3Z8tay8KFZ8Kw40kFy5CrsFkF1j
	9Fyjgr98ZF4YyaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I
	8E87Iv6xkF7I0E14v26F4UJVW0owAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY
	04v7MxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r
	1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CE
	b7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0x
	vE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAI
	cVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2Kf
	nxnUUI43ZEXa7IU56yI5UUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2snE6YQxAACs-

Board test: same tree and .config as the running kernel, booted from RAM
so nothing is written to storage.  Both amplifiers probe, and with no
dvdd-supply node the log says "supply dvdd not found, using dummy
regulator" instead of failing.  Two playbacks over hw:0,0 returned 0;
dmesg had no start, PLL-lock or fault messages.

What changed since v1:
- dvdd: devm_regulator_get_enable(), not the optional variant.  The
  optional call returns -ENODEV without a supply, so those boards failed
  to probe; the non-optional call hands out a dummy regulator.
- I2SEN: the driver no longer writes it.  With the bit held clear, SYSST
  read 0x0211 (NOCLKS clear) and the PLL still locked; SWITCHING (bit 8)
  came up only after the bit was written back.  The profile sets it.
- fixes 1-5 first, cleanups 6-11 after.  Old patch 3 is three patches now
  (optional RSTN, default ACF name, DVDD).  The FW_LOADER change is gone,
  the redundant comments are removed, the delays are one enum, and the
  patches that fix code already in the tree carry Fixes: tags.
- the delays patch only names values: the mute before TXEN off stays
  10 ms and the PLL wait 100 ms.
- shutdown: boards without an RSTN line now go through stop(); boards
  with one are held in reset, which already cuts the output, so that half
  is unchanged.

Not in this series: profile get/set and a "Playback Switch" control,
full rate/format support, set_tdm_slot(), the 48fs I2SBCK mapping for
24-bit slots and CCO_MUX.  Moving start/stop off the trigger work item
needs a hardware check on PLL lock vs BCK start from DAPM alone.

Qianhui Xu (11):
  ASoC: dt-bindings: awinic,aw88395: drop unneeded AW88461 constraints
  ASoC: codecs: aw88461: fix the I2SCTRL1 field writes
  ASoC: codecs: aw88461: support boards without an RSTN line
  ASoC: codecs: aw88461: fall back to a default ACF file name
  ASoC: codecs: aw88461: enable the DVDD supply
  ASoC: codecs: aw88461: give the volume control a TLV and the usual
    name
  ASoC: codecs: aw88461: use named delays and poll timeouts
  ASoC: codecs: aw88461: simplify the profile loader
  ASoC: codecs: aw88461: use dev_err_probe() in the probe path
  ASoC: codecs: aw88461: keep the stop error paths uniform
  ASoC: codecs: aw88461: name registers and masks consistently

 .../bindings/sound/awinic,aw88395.yaml        |  20 +-
 sound/soc/codecs/aw88461.c                    | 341 +++++++++---------
 2 files changed, 187 insertions(+), 174 deletions(-)

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This series was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted below; the design decisions and any errors are the
author's.

2.53.0

