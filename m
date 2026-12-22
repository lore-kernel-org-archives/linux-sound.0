Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942755;
	b=tNhNvxsvS3VXeyLL9yBxb5OPAe6XUFq0kAaN7kvjt5+uDjqvujFZwHO+8AP2lDDlKIhp
	 7DJMko+Yy2dQVZj0yvCGFi1GyuyWZSiSLdTbX3B1JMkMLUR84veMvGH7nBQaP9UKDb54f
	 dv2Bv10dwLIMPvC8vd8VCyrL6JS02DsAilFOQxPWTrlgmim5UVhO6NZieFxNbK4uDPmS8
	 XRrLhLns6hAAV5LsVMmx6Kkv7wbbHMhyXRI3s7OCANrm1jUc2oCwfGYnBqlA1F2e2ydKg
	 +/iEAd2j6au5/Vpm32OFK6UQ1h4rLgBJRAn8Ffv2rbCy5lDajf3CqsRHMbXfrkISmBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942755;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=yabVprym/G9Yf1jyicgm6Q93vxwQK3hhOdJArxgZNCo=;
	b=LlEHrp4TBmvj3FsBNe5v0/toVDixIDX2S/rDk5ZL+8OyItscFgfOC0X+b0E4s+OuJOFd
	 hRdhrWUrxtBnndWYjs9f0VT6FVrvgwsQWHWMlS3gHbhISS86d0oYa0VpJDbBZc1ruXXM6
	 yruOtuXkcIajm1KhXjUvbmtPn69ZqVNJv3Sea898zEIXpp9/cIA/kUbsTTCNUZqy+VLoH
	 RkLywS3BS2Q5Rt39Dqj/zHIhKRaMh08SLoWhfizGn6NsIDZ8W9kRiA78wXjH1nKFAX2ln
	 WO0T9wN+RMPelK+FdD1krbJ16kDkjhI4f2r4NGW8Ot6U0fLX2Qp81cRHFZqrBF/kAYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Chz2URc4;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3DE4606A336;
	Tue, 22 Dec 2026 12:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3DE4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Chz2URc4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=yabVprym/G
	9Yf1jyicgm6Q93vxwQK3hhOdJArxgZNCo=; b=Chz2URc4KyQnQpzJyN4JOYmPg7
	L9YNm2+DeeDFalEOQv/kJxiLc4XqYh8UIksGKy5S4HlUVvn4F/5W0zdW0vdfJsm7
	kNUCBSHoWpCo5gzosoftW/I9MlUdbTOho+SEl9DMaUuE01tAzlmmdcOa0XpFlnQP
	TQuBKMzEAwHzRFCaY=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgA3w0fNbSprd9GLAQ--.65S2;
	Tue, 22 Dec 2026 20:32:13 +0800 (CST)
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
Subject: [PATCH v3 00/11] ASoC: aw88461: fixes and cleanups on top of the applied series
Date: Tue, 22 Dec 2026 20:32:02 +0800
Message-ID: <20261222123213.1311302-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgA3w0fNbSprd9GLAQ--.65S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJFy7AFykJFWkuFyktFyrZwb_yoW5GrWUpF
	s8Was8tF4qgas8Ars5Aw18Aa40vrWxtan8Zr1kJ34fA3WYgay0kFs8Ka1rJFy3Crn2k345
	uFsFgr95ZF4YyFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_tr0E3s1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY
	04v7MxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r
	1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CE
	b7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0x
	vE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAI
	cVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2Kf
	nxnUUI43ZEXa7IU56yI5UUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sptqZQbQAlsU

Board test: same tree and .config as the running kernel, booted from RAM
so nothing is written to storage.  Both amplifiers probe, and with no
dvdd-supply node the log says "supply dvdd not found, using dummy
regulator" instead of failing.  Two playbacks over hw:0,0 returned 0;
dmesg had no start, PLL-lock or fault messages.

What changed since v2:
- the binding patch only makes reset-gpios and firmware-name optional for
  the AW88461 and keeps rejecting awinic,sync-flag, since the part has no
  phase-sync input.
- reset recovery without RSTN: aw88461_recover() no longer returns early,
  so the software reset and profile replay in aw88461_apply_seq() and the
  I2S format restore still run when there is no reset GPIO.
- probe reset sequence: the reset pulse and its two delays now sit in
  aw88461_hw_reset(), which returns early without a reset GPIO, and the
  devm reset action is only registered when the descriptor exists.
- the volume control patch carries Fixes: e316e097ee60; the delays are
  named after the step they belong to and the usleep_range() slack is
  named too.  Values are unchanged.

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

 .../bindings/sound/awinic,aw88395.yaml        |  13 +-
 sound/soc/codecs/aw88461.c                    | 385 ++++++++++--------
 2 files changed, 224 insertions(+), 174 deletions(-)

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This series was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted below; the design decisions and any errors are the
author's.

2.53.0

