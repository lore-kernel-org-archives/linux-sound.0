Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105025;
	b=HQUTeVZvapAzzwC2eOthwXGR7iM+emFEGan8JXiG3ItCoE3qmYmikGyZJSJXRSPrhwlU
	 0eKGwNcSnUpt4GQZA53IIpzgA6v6ozBpt9B0L/ULzjn2h1mBoTQsOznrjt7a4BJaxNxWG
	 CFut19jg5+QdHsW+p+dm0p6DQi0jO0/I+nhkU58hjRYE8pXTqvvdgpO8ANLsxYe0m0t2I
	 5UXv6PAbPIRPA4cqnURngIqLGwYjwhI+vL+sVJ3OoB2FLuJyAEX0NpHRQit1EoogfZv3h
	 CmKf9bjEbn6ZrLLT7uR67wZo7PG3xOLqEkvRB7t03vX57U7L1O0l2hNPZxMA8DNmmhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105025;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=tHfWx4/SA5Ll/heIM80HinVAn6cXGNc5PJNigjeopcU=;
	b=0byShKcl99gQUGfD4NPTqE0esstrqeesrS/Dd6Mwhdm0u0H0K+iNzW6S9+qZ70rktCt3
	 NiE2l3R6aLUxcUXm/jUBE5K76oHBoSmOyTTtVw01N17mpP4nSBGO2h41Gz89BMhFj1MPK
	 t14stUWcc4cgqTPiGSlGb1NEVLltsHDKeAvEyAoYo3bkmDEWLlI8DPdwt6uHvOR2syes1
	 NuD4+isEoFYCukQ1UeJu/qjFeAYPlqRm/u1U7iyULY9ERQWls3E/ofa++8uJZke/WH06y
	 wQw6NH7WOlyntApD2vHd0GwRjnENbz3igkrWfywMnO1qRqE1Yy93En63IngtfEGB26w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=GTkflbIw;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3406606A325;
	Tue,  1 Dec 2026 06:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3406606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=GTkflbIw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=tHfWx4/SA5
	Ll/heIM80HinVAn6cXGNc5PJNigjeopcU=; b=GTkflbIw9FT3h7/roZnxxZVi15
	Pqyj/9ej/HOkfuXI66Vs+BmCzsF8AdRwq4BHRvIbZm+GCDZzYPo86iuXzE3MOtci
	caIYg0N1FpQGc21xJPWtgU0O0U6/d9+k7Xvgx5hDi3viiXTFiL5FuZU547+qASF0
	B3JMJmmpVPpAdJR9g=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBn0yceYw5rl2gVAQ--.485S2;
	Tue, 01 Dec 2026 14:03:11 +0800 (CST)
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
Subject: [PATCH v3 0/2] ASoC: aw88461: add the Awinic AW88461 speaker amplifier
Date: Tue,  1 Dec 2026 14:03:08 +0800
Message-ID: <20261201060310.2982169-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgBn0yceYw5rl2gVAQ--.485S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJF1xZw4xZw13Cw43AFy7ZFb_yoW5AF4fpF
	s5G3s5tayDGFWfC34ftw48Ga4rAFZ3Ga15GF1ft3W2kw45JryIyrn8Kw45uFW7Crn2v3Wa
	qF4a9395u398AaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvGb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkI
	wI1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr
	0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY
	17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcV
	C0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY
	6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa
	73UjIFyTuYvjxUqiFxDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2sOByIAjwAMsT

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

Changes in v3:
- aw88461_down() now also drops TXEN and restores the volume to 1023, so
  the chip is parked in the same state aw88461_stop() leaves it in.  The
  helper is entered from any failed step of the stop/start sequences, and
  without this the next start() would bring the chip out of power-down
  with the transmitter already enabled instead of following
  PWDN -> PLL lock -> AMPPD -> TXEN, and would unmute before its fade-in
  had reset the volume.  Nothing else changed; patch 1 is byte identical
  to v2.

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
 sound/soc/codecs/aw88461.c                    | 657 ++++++++++++++++++
 4 files changed, 684 insertions(+)
 create mode 100644 sound/soc/codecs/aw88461.c

-- 
2.53.0

