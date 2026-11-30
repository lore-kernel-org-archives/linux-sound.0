Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796082484;
	b=ReSWdAyN6aocnQcvnL0jiZCiwjh0hXWXeJKhVSkP0F199cYTydJ3444fOqOg7x+1n7hc
	 Nbfc/tP+83oucbSgcv9zC3IF9VBgPkl9ZK0yEvbFmIGAspPuhNmvHsd7PcZJnyWd0Ve46
	 34CLPG0w8BhyjtCoS33eMU4uNWKvOyrERFNVyrm8o0ZZRhZjafFlHi9BMpX/1LGcAmuvt
	 tGGY5amekUlkZLfbXGJslOb/kX9alGlG2yTu/n05ySjujITUreMx4nGc0xohU/xhbyONX
	 76ZUpM/YVTVPkiUPjs095J14L1T+xxWGbJpcSv/0hKCnNs575ylZ29CP2B4YFl2eh4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796082484;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=mgLGWzkTcB++nrqoSG89tEKFDYli3PoCaCpzNG7EuQU=;
	b=ARbQAkQoaBdjr81R1wisZNhuhW+gDKsIGjiMKelf0uDi7mgM9rL3Nj572Hegy8oHW9Ol
	 zuWZ6r1xruiB+dk5T+VHytx9KiP6U3flBhuMH2bMVSwcHCVQ2npL/3H4MHQaoLC35Sixp
	 wf11SBz93EDLEWrOZXMo/XkJNZhNNIC4Mp2lqBllVbRYKQsWO9h28tW4nex/OIVUxStX+
	 SSDUTXUuHCDJ4W3yu+36YJBwwGu/NG5r/Rfe7+pu2iVxfNHPvIHPK6dc+sPZPln+J1EI1
	 +4X9SWlGVKNXtiVUWP+vHvxxTRNJIyaQObBqhNuXp7w6xQL1gnOJoX54QdIQBJzaNWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=fygy4OjP;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B42B606A69E;
	Mon, 30 Nov 2026 23:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B42B606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=fygy4OjP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=mgLGWzkTcB
	++nrqoSG89tEKFDYli3PoCaCpzNG7EuQU=; b=fygy4OjP3QQ/MrMHunRiU9XBkn
	JiZTJkWuL7ySRkRAIG3nZWSBxg2AUZYrvKEEUbC1iZaPlERtRapAyYaDv35M9bXA
	uMzFps7YqK3zrYbhJ2UeUmSiqMYENxKpvFVcuxWtska2IIS+hrz20NcMFFLwFs55
	H93R/fWRARILaFYpE=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgD3azAhCw5r_qkTAQ--.3395S2;
	Tue, 01 Dec 2026 07:47:47 +0800 (CST)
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
Subject: [PATCH v2 0/2] ASoC: aw88461: add the Awinic AW88461 speaker amplifier
Date: Tue,  1 Dec 2026 07:47:43 +0800
Message-ID: <20261130234745.1063224-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgD3azAhCw5r_qkTAQ--.3395S2
X-Coremail-Antispam: 1UD129KBjvJXoW7WrWfCrWfuFW7GFWkKr13CFg_yoW5JrWrpF
	s5G3sYqa1DJFWrC34ftw48Ca4fAFZ3Gay3GF1fta4UAw45Xryxtrn8tw45uF47Crn2v3Wa
	qFWa9rZ5uw4DAaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY
	04v7MxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r
	1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CE
	b7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0x
	vE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAI
	cVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2Kf
	nxnUUI43ZEXa7IU56yI5UUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2sNCfk+7AASsG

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

Changes in v2:
- Do not latch a permanent error when the start sequence fails.  The
  amplifier is parked muted and powered down, so the next playback can
  retry; the reset line is cycled only for a real hardware fault.
- After such a reset, replay both the ACF register sequence and the I2S
  format computed in hw_params(), which the reset would otherwise drop.
- Only over-current, over-temperature and boost faults are treated as
  fatal, and they are checked inside the poll loops, so a stuck clock
  fault ends as a retryable power-down instead of a timeout.
- Select the Music profile by name for V1 ACF images, whose profile ids
  the library renumbers sequentially.
- Initialise the software volume to the profile level, so the amplifier is
  not stuck at maximum attenuation before userspace sets a level.
- Verify the expected SYSST bits after each poll loop; a stop/start race
  could otherwise enable the output without PLL lock.
- Add the driver to SND_SOC_ALL_CODECS.

*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.

Qianhui Xu (2):
  ASoC: dt-bindings: awinic,aw88395: add the AW88461 variant
  ASoC: codecs: aw88461: add the Awinic AW88461 speaker amplifier driver

 .../bindings/sound/awinic,aw88395.yaml        |  11 +
 sound/soc/codecs/Kconfig                      |  14 +
 sound/soc/codecs/Makefile                     |   2 +
 sound/soc/codecs/aw88461.c                    | 645 ++++++++++++++++++
 4 files changed, 672 insertions(+)
 create mode 100644 sound/soc/codecs/aw88461.c

