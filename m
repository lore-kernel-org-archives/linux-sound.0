Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052546;
	b=Afo1MnlQgxZgUc25FBPBFBeTKfK+hR2QPaG4MIOlqoJ86mOQTgkCmzDcFJHnRxlg4bM3
	 ptE7gmoR2kioB+Dw3+E69gUIDWHUUzg5s63prcUwgf93+YQItYgilv6QTg6+DIxM3vteY
	 O9XWkZURNn/HvgxQ2johoYM6b3NMHYcqtRt8rhQwLpD+0pVSoK5aAlYy86UYGaUDvM1lB
	 WrYP0WiB62QarfSR5J7Up441GLlSkdSa9D8VEX+KYK1vCrWJf0RsYZlvqSXpQWBoIc4VJ
	 UJNADH8IRKHKuG+9j+bM7jMT03oNZiCGikUGk5qd2jTM60umzZAlzmB103mURFvKr9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052546;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=zRig5Lpmg3eh+m7DtqTcKaB/TZBgAVM+8aoYOHWU+AQ=;
	b=IqL1rN3dGuoQ/qcCr0e67VncRGzTESnFnci1KQYxwHqPK8IUF2gNF3vij3Rh0uYlk7+J
	 q+qTgn0wPRgnmFN1/0JknZ80/eekIR7cOdbxJMySOU08k505t92maoW4QisyTBiyDl0tH
	 wH3Uzc63VASe1bw3/CAXTCHrEqDl13NZAmOrDsLB6lH5AG3o9Us0Y3iE8K6B+tOvKz938
	 10g6zz5gJv490/XBdQwVtEiyxv5BgLn58kmUIoo8EAgkcKRbP6FkINDNRoIitfXEfiBrX
	 3YJeNOHDlnvEdiB02MnV5kTl7owYcJW5xOg3h0fZzwDNcBO5FvmRJpOivD+7P7yQqFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=K6mCXksz;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78413606A320;
	Mon, 30 Nov 2026 15:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78413606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=K6mCXksz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=zRig5Lpmg3
	eh+m7DtqTcKaB/TZBgAVM+8aoYOHWU+AQ=; b=K6mCXkszSe+lwNVkCA37Nx3+4S
	IqB0x/WiIOn2+AeWzg7H/qMu1x4gDaNrzYZl2nApK+BA2gv9T3lWDO/dasZgfbJC
	Rt/A2xg2CO41r42zrUYfIDhP/4m615qYEPwaCKhDX71um8e2RjW9l1lYnOiVCQSg
	bo+JYy28i57QumcsE=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDHSD0mlg1rbRQSAQ--.1304S2;
	Mon, 30 Nov 2026 23:28:39 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: broonie@kernel.org
Cc: lgirdwood@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wangweidong.a@awinic.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] ASoC: aw88461: add the Awinic AW88461 speaker amplifier
Date: Mon, 30 Nov 2026 23:28:36 +0800
Message-ID: <20261130152838.979263-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgDHSD0mlg1rbRQSAQ--.1304S2
X-Coremail-Antispam: 1UD129KBjvJXoW7WrWfCrWfuFW7GFWkKr13CFg_yoW8uw48pF
	s8Wa98JF1DGFWfC34fJr48ua4FyrZ3JFW3KFn3ta4jvw15XF10qryjyw45uFWUGrs2yF13
	tFWag3s5Ww45JF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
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
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREGB2sLZCEIpAAvs3

This adds support for the Awinic AW88461, a speaker amplifier of the
AW88xxx family that is used as the speaker PA on Lenovo TB322FC (SM8750)
tablets, where two instances drive the left and right speaker.

The part reports PID 0x2308 and is tuned from an ACF firmware image, so
the existing AW88395 device library is reused for parsing and profile
selection.  It differs from the other family members in two ways: it has
no sample-level VCALB backup register, so the startup ramp is done by the
driver itself, and it is always wired to a reset GPIO and always needs a
firmware image, which is why the new compatible makes both properties
mandatory in the binding.

Patch 1 extends the existing awinic,aw88395 binding, patch 2 adds the
driver (Kconfig + Makefile + sound/soc/codecs/aw88461.c).

On the tablet this driver is what the everyday kernel uses for its two
speakers: both instances bind (i2c9, amplifier@34 and amplifier@37 with
awinic,audio-channel = <0> and <1>), the card registers the two
components aw88461.9-0034 and aw88461.9-0037, and it exposes a
"Left Playback Volume" and a "Right Playback Volume" control (0..1023).
Playback of a left-only and of a right-only 1 kHz test file returns
without error and leaves no PLL lock or amplifier-ready timeout in the
kernel log, and both volumes and mute are honoured.  The device-tree
consumers for the tablet travel with the board support series, not with
this one.

---
Qianhui Xu (2):
  ASoC: dt-bindings: awinic,aw88395: add the AW88461 variant
  ASoC: codecs: aw88461: add the Awinic AW88461 speaker amplifier

 .../devicetree/bindings/sound/awinic,aw88395.yaml     |  11 +
 sound/soc/codecs/Kconfig                             |  13 +
 sound/soc/codecs/Makefile                            |   2 +
 sound/soc/codecs/aw88461.c                           | 547 +++++++++++++++++++++++++++++++++++++
 4 files changed, 573 insertions(+)

*** AI-assistance disclosure ***
This series was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted above; the design decisions and any errors are
the author's.  The same disclosure is below the tearline of 1/2 and 2/2.

-- 
2.53.0

