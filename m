Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798850422;
	b=udUK21tBAt3ZZ6w5t15Ga+sUB4V95i78ulP1u61Hl27NAE24nbRJgNkWRhW73K8ImQFz
	 9XVlUZZNs3HzHRyI8pmzh/29gBephW8SvJ/7gptHlRcG7MYeNKFue6u106J/M70KjLO4c
	 ctuNS8GYul+tdDRLWjh/mFR3x/Ke62hiEAfJt0zcSp15cRKaN5uyPOidfMjluJGh+EaJ7
	 lmp9XXcyI6FzeDQzBmeUEBV3CGcccozDvfOQbwiHR1iI1x7UMKqvyVsLOloA4e7B224eW
	 4diT1O9vVuYsSwy1a4nm/jVzbUmug8k3VjT7s3DMTsFEzNK5GfOdnVxW28CybJxCDeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798850422;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pgEpupvG2JzMklJnVb4n9ZCfqFdyO2SJu8F/M3p2aNA=;
	b=Q3Pyd5Kd7wWdrLlsbqa1S3vK4RlTko0ExRNONTemBusJPu8njR2KGOf12E8OdFjz12Hi
	 NP+wrrpa2OU6Pdr24Zgwn/9u7l4N/IdFzL3fIpBJo6p3F0Lh8L3waqsTY0sfcxcf7hIbZ
	 vulkaCUjgkThrlTw+cRnqLEHVYN5M79DdUuTeqDD5d7w9/NbJbbSVBwls2SJclKrFsy5N
	 WoEdifVgVNJ0yBXuRuDM95SE6gMZtgXjO2pT3duBxxN63fFCgpJnYq//0wXeCkce+X8Xc
	 KPFLWwzouL2vMW8VQq7XLH1PRrhVY2DCQxr54T2/HADt+WfaOvrilXJlbYeppgWtq9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CweaeQve;
	arc=none smtp.remote-ip=95.215.58.69
Received: from out-69.mta1.migadu.com (out-69.mta1.migadu.com [95.215.58.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B25606A31F
	for <linux-sound@vger.kernel.org>; Sat,  2 Jan 2027 00:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2B25606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CweaeQve
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Pc91A7TYTfbNsth+fOJ5rO+Vc5xw+3F92m23P2zLKyg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798850419; v=1; x=1799455219;
 b=CweaeQveLa5IkuMuMHl762vC6xCoVOr4zsDPZFdt4YUIbBn0GkTLhe5iJcmBWWvlUO49+xD9
 3aJq1fCHfcOx74tTN2OhU7evPHCT/p+QOOmtCBHcqgDVXy6cP4pfQqQM54Fs57jEA9OEJ2x7qEW
 VjrAX92s+SvZVhxthmxcqIqY=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 89a766a74c755c26;
	Sat, 02 Jan 2027 00:40:18 +0000
X-Mizu-Trace-ID: 89a766a74c755c26
X-Migadu-Flow: FLOW_OUT
From: Marco Giunta <marco.giunta@linux.dev>
To: devnull+webgeek1234.gmail.com@kernel.org
Cc: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Val Packett <val@packett.cool>,
	Weidong Wang <wangweidong.a@awinic.com>,
	Aaron Kling <webgeek1234@gmail.com>,
	Teguh Sobirin <teguh@sobir.in>,
	Marco Giunta <marco.giunta@linux.dev>
Subject: Re: [PATCH v2 0/6] ASoC: codecs: aw88166: fixes and cleanup
Date: Sat,  2 Jan 2027 01:39:45 +0100
Message-ID: <20270102003945.37986-1-marco.giunta@linux.dev>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-aw88166-cleanup-v2-0-b968f5d8a411@gmail.com>
References: <20261231-aw88166-cleanup-v2-0-b968f5d8a411@gmail.com>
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

Hi Aaron,

Thank you for your work on this. I'd like to remark on some things I
noticed while going through v2. A bunch of these overlap with Mark's and
Sashiko's findings, but I still think they are worth addressing before v3.

* Several comments on v1 weren't addressed in v2: Mark's question about
  the switch from PLLCTRL2 to PLLCTRL1 in patch 1 and his point that
  aw88166_hw_params() only stores state (see below for both), his request
  to explain why the fade in/out and the async start can be removed in
  patches 4 and 5, and Cezary's request for patch 5 to describe what the
  current code does and why removing it helps. It would be good to see
  these addressed in v3, or to get a reply on why not.

* Patch 1 doesn't build on its own: aw88166_dev_configure_syspll() names
  its parameter aw88261 but uses aw88166 in the body. Patch 2 fixes
  this, so the series as a whole builds, but bisection would hit the
  broken state.

* Patch 1 moves CCO_MUX from PLLCTRL2 (0x52) bit 14 to PLLCTRL1 (0x51)
  bit 8, which is the aw88261 layout. Mark's suspicion on v1 was right,
  I'd argue: the public datasheet doesn't document the PLLCTRL registers,
  but e.g. the Qualcomm release of the vendor Android aw883xx driver
  (v2.0.5) configures CCO_MUX for PID 0x2066 (i.e. the aw88166) in 0x52 at
  bit 14, which is what the upstream driver already does as well.
  With this patch, an unrelated bit of PLLCTRL1 is written and the divider
  is never selected for 8/16/32 kHz.
  (In case it's useful: the vendor driver has been a good source of
  information for me on undocumented registers, e.g. for commit
  664824782df6 ("ASoC: aw88399: skip BSTS check when boost converter is
  bypassed").)
  In v1 you mentioned that with this series the stock Android firmware
  works, while before it needed binary patches. But patch 1 does two
  things at once: it moves CCO_MUX, and it makes the driver set the I2S
  format (sample rate, bit width, BCK ratio in I2SCTRL1) from hw_params.
  The current driver never sets the I2S format, even though it advertises
  several rates and formats: it keeps whatever the firmware configures, so
  it only works if your platform sends exactly the format the firmware
  expects. Programming I2SCTRL1 from hw_params fixes that mismatch on its
  own, and could explain your result: for example, the sc8280xp machine
  driver in mainline forces its backends to 16-bit at 48 kHz, while the
  firmware may expect 32-bit slots.
  CCO_MUX is a separate matter: it only depends on the sample rate, and
  the divider is only needed at 8/16/32 kHz. A mismatch in bit width or
  BCK ratio at 48 kHz doesn't involve it, so unless your testing
  included streams at those lower rates, it can't tell whether the move
  is correct.
  Was there a specific reason to move CCO_MUX, other than following
  aw88261, and does the series still work for you without that change?
  Since you patched the firmware binary before, you probably know what
  it sets in I2SCTRL1 (and PLLCTRL2): if it expects a different format
  than the one your platform sends, that would confirm the above.

* As Mark pointed out on v1, aw88166_hw_params() in patch 1 only stores
  the new rate, width and BCK values; they only reach the hardware in
  aw88166_dev_start(). In the common case that's fine, because a new
  stream goes through PRE_PMU and the start, but if hw_params() is
  called while the amplifier is already powered, e.g. when a stream
  with a different rate is opened within DAPM's power-down delay after
  the previous one, nothing reprograms the registers and the amplifier
  keeps running with the old format. Writing the I2S configuration from
  hw_params() itself (or at least reapplying it there when the
  amplifier is already powered, stopping and restarting it if the chip
  needs that to relock its PLL) would close that gap. As you noted in
  your v1 reply, aw88261 has the same issue, so the same fix would apply
  there.

* Patch 2 accepts 16 TDM slots and writes SLOT_NUM = 0b110, but the
  AW88166 datasheet only supports frames of up to 8 slots (I2S and
  TDM1/2/4/6/8), with other SLOT_NUM codes reserved. Likewise, the TX/RX
  slot fields only accept slots 0-7, but aw88166_set_tdm_slot() only
  rejects slot indices from tx_mask/rx_mask above 16, so indices 8-15
  are written as reserved values, and 16 doesn't fit in the field at all.
  The checks should reject indices above 7 (and ideally >= slots). As far
  as I can see, the AYN boards use plain I2S for the amplifiers, so this
  path may not be exercised by your testing.

* Patch 5 drops the async start, but doesn't carry over the follow-up
  that aw88261 needed for the same change, commit 8b9cb258abf6 ("ASoC:
  codecs: aw88261: complete the start at trigger time"). Without it,
  on platforms that only enable BCLK at trigger time, the start in
  PRE_PMU runs before the clock is there, the PLL never locks and the
  amplifier stays off. This affects aw88166 devices too; based on my
  research for this review, I'm aware of three different ways people have
  dealt with it:
    * ROCKNIX and Armada work around it on the host side, by starting
      the q6apm MI2S playback port already at prepare, which partially
      reverts b54a38af7138 ("ASoC: qcom: q6apm-lpass-dai: move graph
      start to trigger") and changes the ordering for every codec on
      those ports. This works for them, but I doubt it could go
      upstream;
    * AYN's own kernel tree (github.com/AYNTechnologies/linux, commit
      9504cb8 "ASoC: aw88166: start the amplifier at trigger time")
      moves the whole start into the trigger-time unmute. This is
      closer, but it is the approach Mark asked to avoid for aw88261,
      and it has no fallback for atomic PCMs;
    * 8b9cb258abf6 keeps everything that doesn't need BCLK in PRE_PMU
      and only does the PLL check and the actual power-up at trigger
      time, falling back to the full start in PRE_PMU on atomic PCMs.
      This is what upstream accepted, so it's the one I'd port.
  It would be useful to know whether your kernel carries something like
  the first two (see also below); that might explain why the
  synchronous start works on your devices.

* Patch 5 removes aw88166_codec_remove() entirely, including the kfree()
  of aw_cfg added by Arina's recent fix in commit b5902511f561 ("ASoC:
  codecs: aw88166: Free firmware copy on component remove"), so aw_cfg
  now leaks again on re-probe. Only the cancel_delayed_work_sync() line
  should go in this patch.

* Patch 6 assumes the aw88261 volume encoding (6 dB + 0.125 dB fields),
  but on aw88166 the VOL field is linear: the datasheet describes it as
  "from 0 to -96dB, in unit of -6.02/64 dB" (i.e. ~0.094 dB per step over
  1023 steps), and the Android driver keeps the identity conversion for
  PID 0x2066 between the register and dB values (only adding nontrivial
  math for aw88395). With DECLARE_TLV_DB_SCALE(-9000, 25, 0) and a max of
  511, the control advertises -90 dB to +37.75 dB, while the hardware goes
  from about -96 dB to -0.09 dB. Also notice that DB_TO_REG_VAL() is an
  identity function as written, which is consistent with the above, but
  it includes some redundant maths, so it could be removed or simplified.
  Since the step isn't a whole number of 0.01 dB, I'd suggest exposing the
  full 0..1023 range, inverted, with
  DECLARE_TLV_DB_MINMAX(volume_tlv, -9623, 0) (1023 * 6.02/64 dB), which
  describes the field almost exactly, or DECLARE_TLV_DB_MINMAX_MUTE if
  you'd rather report the minimum as mute, since the driver already
  treats 1023 as such (AW88166_MUTE_VOL).

* Patch 6's commit message says it no longer resets the volume when
  switching profiles, but the diff doesn't touch the ctl_volume = 0
  reset in the register update path, so a profile switch still jumps
  to 0 dB.

* The commit messages, carried over from Val's aw88261 series, don't
  really explain the changes on their own. Each one should describe the
  problem in aw88166 and how the patch solves it, so that it makes
  sense without reading the subject line or the aw88261 thread. For
  example:
    * patch 1 calls the existing code "the strange downstream routine
      that tries two divider modes in sequence", rather than explaining
      why trying both modes is wrong and what the new sequence does
      instead;
    * patch 4 says 'This "feature" was copied from downstream, but it
      does not belong in the kernel at all', without saying what the
      fade in/out does, what is wrong with it, or why removing it is
      the right fix;
    * patch 5 says 'Codec drivers are not supposed to do anything like
      this' and 'Let's not do this', without saying what "this" is.
  Dismissive wording such as "feature" in quotes or "strange" doesn't
  help reviewers either; a plain description of the behavior and its
  consequences does. The second paragraph of patch 5, describing the
  delayed audio start on the AYN Thor, is a good example of what the
  rest should look like.
  I know it may seem unfair of reviewers to ask you to drop wording that
  was already merged in the kernel. I don't really have context regarding
  Val's series' review; if it helps, I would have raised the same concerns
  had I been involved with that review back then. But in general, my point
  above still stands: good commit messages describe clearly, plainly, and
  succinctly why something is a problem and how it's fixed.
  (To be clear, this is only about the wording: the aw88261 fixes
  themselves clearly improved that driver. Val's series was excellent work
  and it's good to see it being ported to other Awinic drivers.)

It would also help to know more about your testing setup overall: which
kernel tree you test on (mainline, or a fork such as AYN's or ROCKNIX's,
and with which extra patches), whether you use the mainline device trees,
which firmware file, and which sample rates and formats actually reach
the amplifiers. Several of the points above depend on it, so it could
be worth describing in the cover letter of v3.

Also, since you've worked with Teguh (+CC) on the AYN device trees (I see
you co-developed several commits for DTs in arch/arm64/boot/dts/qcom):
Teguh's recent commits in AYN's kernel tree, which you may already be
aware of, touch the same areas as this series, e.g. the trigger-time start
mentioned above and an OF match table for aw88166 that mainline still
lacks, so it may be worth aligning before v3 (and the Armada/ROCKNIX
people may be interested in getting their patches upstream too, so it
could be worth involving them as well).

The direction of the series makes sense to me, and it's good to see
aw88166 get the same fixes as aw88261. I myself would like to do the same
for aw88399, but unfortunately I only own hardware using that chip on
HDA/ACPI (no ASoC/DT devices for me to test on).

Lastly: please CC me in future revisions. I have a long list of patches
planned for all Awinic drivers (mostly code QOL fixes/reworks) which I
will be sending slowly over time in order not to spam the list, so I'm
interested in following these developments and helping out myself with
reviews.

Best regards,
Marco
