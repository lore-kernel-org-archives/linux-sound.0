Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.252.153.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069878;
	b=Xf/8GgEcRmvc/HWGXqGrd5QsGlZhidJOOKaGgrSWW14GcADs2hR+gIK/8sJTXzFIcmZv
	 Y6YMFh0BqfCKBbf6IspLPVx+JF1P/NUJFV3aTZFXoFY0+JPORld4FARtWPOpCzV1PJTM8
	 PNNEZqXDMWXTm5PQvN1oBVbJ8BPAYWwHtN3XZTqfU7HYJ1kNyoFaL+iUi9sS6EDXQNfzd
	 JRhCooc3qOKbpery9cy+dabFkqPntWx7Z6NegVZIlCI4AcuCMemw483zfU44WUd+940Bz
	 tH53XsgEm0kSdWF89lymAnk5FoCZCfTWnLdgYLmstKXOCAvVeyofu88hlK29zuq+XNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069878;
	h=DMARC-Filter:DKIM-Signature:Received:X-Riseup-User-ID:Received:From:
	 To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=q40hRKz1ET9aeNeDwVoy6+goU7rOvI9pGick64i1hzg=;
	b=WGLW8vBJHWuTEg+4n2cygtKri08u/rW9Fqdl93YOGTApxofB/30PNQsTqC990k8KKjQU
	 1FyxCge9BnkWOVpmCoC5ZNbB+plWl/9ZSoPMkzsXO4u5ZuYHDSieaqhcZcqKl7fhXYAc4
	 xstM0jfMOE0OwSxNID/zytHxrlzwV2F9Kv3jUAxCVNmjBPcgaaIkAmvcEVOIizYeJPJBS
	 vxlKJpOHMnY8Flwhc17QSr0j/5E9RHt0wuYaRnMdGvmhAtJZtE/CVS15dC1+zfjW59U/q
	 wpxx4jLG7dlIf3qZXDCrAraw55Q6WDG/b6k571NjEqF1QoCQnmeTBZCCetyHIGJ4MQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riseup.net;
	spf=pass smtp.mailfrom=riseup.net;
	dkim=pass header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=AgRorKOP;
	arc=none smtp.remote-ip=198.252.153.6
Received: from mx0.riseup.net (mx0.riseup.net [198.252.153.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A806606A320
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 20:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A806606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riseup.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riseup.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=AgRorKOP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=riseup.net; s=squak;
	t=1796069877; bh=q40hRKz1ET9aeNeDwVoy6+goU7rOvI9pGick64i1hzg=;
	h=From:To:Cc:Subject:Date:From;
	b=AgRorKOPmbnOuWvAtswAcxFZU7fhMxCL7uZq8IwHvso/8w4vf7XVhetGTSrEfoO4Y
	 5mGcNmaUmienLvVXOwhTKmnzo65o2Z2ycqi1HJOphf1SU38QpByLXpNrG/a6TXB2kP
	 BRWp0YV3zbY3W7cD2hy7m0NHFdn45oPTfszUZE6g=
Received: from fews03-sea.riseup.net (fews03-sea-pn.riseup.net [10.0.1.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx0.riseup.net (Postfix) with ESMTPS id 4jdb1K4Z89z9s6R;
	Mon, 30 Nov 2026 20:17:57 +0000 (UTC)
X-Riseup-User-ID: 2938FB62C6339C804656BCA342BA00717D439DB382BD5545DCF8DB953EC4F699
Received: from [127.0.0.1] (localhost [127.0.0.1])
	 by fews03-sea.riseup.net (Postfix) with ESMTPSA id 4jdb1G6W7Qz1xtk;
	Mon, 30 Nov 2026 20:17:54 +0000 (UTC)
From: Rafael Diniz <rafael@riseup.net>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rafael Diniz <rafael@riseup.net>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org
Subject: [PATCH v4 0/2] ASoC: wm8731: interface activation order
Date: Mon, 30 Nov 2026 20:17:07 +0000
Message-ID: <20261130201710.3737693-1-rafael@riseup.net>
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

On a WM8731 that provides the clocks (96 kHz from a 12 MHz crystal, as
on the AudioInjector stereo card for the Raspberry Pi), about one
capture start in five came up deaf: DC offset and noise at their usual
levels, no signal, until the interface was deactivated and activated
again.  The trigger is the ADC powering up under an active interface,
which the driver's ACTIVE supply widget does on every capture start.

Patch 1 powers the ADC and DAC from one supply with the interface
inactive and sets ACTIVE at the last step before the outputs, as the
datasheet's power-up sequence has it.  Patch 2 makes both directions use
one sample width, as they already use one rate.

Changes in v4:
- ACTIVE now comes after the microphone and line inputs and just before
  OUTPD (Charles).  OUTPD moves from the output mixer to an output
  driver widget, which DAPM powers last.  The ADC sets ACTIVE for
  capture, the output driver for playback, and the DAC when the outputs
  are already up for the line bypass.  The converters' supply still
  clears it, after everything else has gone down.
- The ADC and DAC still power up together while either direction runs
  (Mark's point on power, discussed in the v3 thread).  Powering one up
  under an active interface would need ACTIVE cycled, and on this card,
  where the codec provides the clocks, a cycle with both streams running
  left the capture channels swapped in 38 of 52 trials.
- Patch 2 unchanged, with Charles's Reviewed-by.

v3: https://lore.kernel.org/linux-sound/20261128092306.1566199-1-rafael@riseup.net/

Rafael Diniz (2):
  ASoC: wm8731: activate the interface after the inputs, before the
    outputs
  ASoC: wm8731: use one sample width for both directions

 sound/soc/codecs/wm8731.c | 109 ++++++++++++++++++++++++++++++++++----
 sound/soc/codecs/wm8731.h |   8 +++
 2 files changed, 107 insertions(+), 10 deletions(-)


base-commit: 4405c18c95d2d0f99f6c581ef0ee8591a1aa6ccd
-- 
2.47.3

