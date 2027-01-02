Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798855069;
	b=PYkU7YTEqKzwmFyYhHWJQDrys70pCJt1xRvD4uSNv7llDkCcp7qRWk7Yi98NZai5eP/L
	 4rIu6zP8uM00bwAQhpfaPMJLN7CnVwK3ipNTVP1c/q9WFhzi6S8GXwBhycpembfQ3J2a2
	 kXhRcoJIvstzfWkBtjKGVaqXSS9XSV22duETqkHTW3QL/OUzFgFET4m2y8NBepu3/nedS
	 xA9PNw9qj1eSHUVrcc09Tnw/Megv/I+AKQRX40ZlcHGZBXv8GrzSEDLXScr0kHLI2SoSZ
	 lVBhhlqlbYCBGNSI7LL6dibeROo81zmVnyEO/LIkSBbkCjtp19MbiS2FLf3QWZg1DLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798855069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject;
	bh=EthmNFO+YW8Q46GtTk6YmVR21JbbL8nmfvNz7lObSck=;
	b=VmFOubm+tB55onC1kA7OZnlsnLxR26G4ezorUvRIRY69sf4UdBpaenMiXvLDjLgkk791
	 mHF2XHuKLw6WlFM3sruseQfweYNlB9hfYCtWYCgWVjiSgVl4V6z+7ML3utUjOBBWQG/pJ
	 4N0oF4PvrDhANpCUJUtBHlxixvkfXd0q9QvNuxhbVjzG5p/JaFIr9Md+i+lGLHV2I2TsG
	 hjOkzxRo9UuNq8I2iBBJtJ89FrdrzL/MdvY3Ai4BYzV9XC3rlMPJZBEOdzmARvBuGaCqy
	 SMWRNWgrpFBqZts4+7Bok3az5I/dJ/VfMl+OT34GW+mBt0HWXOS3MuHTFBSNEmIZvTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=axCnBnJq;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D94606A31F
	for <linux-sound@vger.kernel.org>; Sat,  2 Jan 2027 01:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26D94606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=axCnBnJq
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-952e8420bdbso959490885a.2
        for <linux-sound@vger.kernel.org>; Fri, 01 Jan 2027 17:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798855068; x=1799459868; darn=vger.kernel.org;
        h=subject:content-transfer-encoding:content-type:mime-version
         :references:in-reply-to:message-id:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EthmNFO+YW8Q46GtTk6YmVR21JbbL8nmfvNz7lObSck=;
        b=axCnBnJqlB3bLbhDxZStavgeGo6z+ZjalM6VTCpoajbr4hJgTmRn/05tgEj72T2Lq1
         IuimjGOTf3ZMQxEsVNaOKY7aPCjWdeyQ8gGV0nNLkKbRswnZxfklJ6IZAVyCLKGPAmhE
         uUyia0CDK46fyMR+0G5A8fN5r8FZ46br61neRC9vQZuM0vCwElxHKjonMYXVUkrhxYQG
         u8PgHUvv0cTRNNJX54mBvGrRaSXYOS7VTEvgZv90EFlatjZ4iw+iXYQWJUthnGh08tgN
         ERvH2u+uV7fg7a8J21ea2jg9PCY2N7OkLX2Yx0OmMVsqfximCfPxCGiidQg+9s5fxF/V
         qbVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798855068; x=1799459868;
        h=subject:content-transfer-encoding:content-type:mime-version
         :references:in-reply-to:message-id:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EthmNFO+YW8Q46GtTk6YmVR21JbbL8nmfvNz7lObSck=;
        b=MGfm8rEj/yhVqnYYEmKrClsKtm6CHvLLN5ZbTQGVLnSKzX4P+Lhxhr3I5jqq/Q2nQP
         nGkGPGoX5DQtT4dp6lJ9azWd7NP3uNfrkZM0BnfmCc6Kk+QUKc2oUKYHpVxHCks6ASIA
         zvTsT5UrpHdbmQwj9KbPKPwdBHs2x/Tfjx9UH8vH85byeUkHvPPao/dC2jMbPLzWCsLJ
         kihb4yuO5HD367+hsFDItlHmb55zA/za2DDWqcj+V/YqNwKWeADepmclHckaia+z0vp+
         MxF/F7Q42DoItjoWXMgCWdtgraBAU1MzmCPcLQ34LIIPSzYIzl0cxC4HZ7r0e1MPTpAD
         Iy0Q==
X-Gm-Message-State: AB4q+uERGGGGlUbl+wBCyI2nQxEOwIFKqyqcQFMfuk0jFSLRBj8HP0NT
	pwjrribmSftGaQ8qZHim+krfzF8VWKpEj0a5rWGA3DA7Kso4Ty3/QjJt
X-Gm-Gg: AZFdTZfTCnXcatthat7BOUtxImwpk8T14e1lBDwQEanNdeAb8NtxUbdUOV9AfUfH23e
	xne4CJg2x9H2dWfGXE5ICcSsSk2ymh2b48SCApwTGpgEG785dIbd0zkBoZ6waMTd3s1UWnQsaRl
	/lNin4fQAt5kbHDGm5RD1SzEWYbM032Whm8607pHEDZNUy1BriEyfvKXxGAu3r/bvOBPOpZOjlF
	HCBofJ1NiN0g0k+sHZ9vaP57FNXLahbb0iJDzRVGn96yMY17XI2gEzbwoI5qdxrxcTCcu2XQAeD
	Tk4K4YWbftQUUP4/W54rUV85d5Y25do3FomR3O17hudbdw1eYIVZldVvOOBAeQhB4lo13oIJ7Cr
	spkYs126vMrR4ODbQXrD1d/QR8x2QeuyirJ2rway5nBME9JujZgKoBtrKl8LsI2NTBZwpM/a47o
	Kck78WxN6+eveFeKYDiYUmaZtd0Q1XLOCTe9XPkJ7VeRmeMDphGX/7bDQKKyLGdO+DRN/UulIVB
	hjaxP/4+1Dc3hadNXy9yy1P7NEa1zXG5kqkiOpeNuEpzLVb2VYW1ad+qhtk1FqSM/OG14RDgplj
	4z1XzgJKObcHQtmlFUupET1yDsFOp3M/m+Mg4SxWBA==
X-Received: by 2002:a05:620a:2556:b0:93c:2c15:e510 with SMTP id af79cd13be357-9562c5d1a30mr6295111285a.37.1798855068043;
        Fri, 01 Jan 2027 17:57:48 -0800 (PST)
Received: from fedora ([74.72.148.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4ca31sm3116844485a.15.2027.01.01.17.57.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 17:57:47 -0800 (PST)
Date: Fri, 01 Jan 2027 20:57:45 -0500
From: Chase Fiore <chasefiore@gmail.com>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Message-ID: <20270101205639-aloop-period-9a6685ce811f-1@mail.gmail.com>
In-Reply-To: <20270101205639-aloop-period-9a6685ce811f-0@mail.gmail.com>
References: <20270101205639-aloop-period-9a6685ce811f-0@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
Subject: [PATCH 1/2] ALSA: docs: Fix the resolution formula for snd-aloop
 utimers

The document tells to calculate the resolution of a userspace-driven timer
for snd-aloop as 1000000000ULL / frame_rate * period_size. In C that
truncates before multiplying: 48 frames at 48000 Hz give 999984 ns and not
1000000 ns. snd-aloop compares the resolution with the period time of the
PCM for equality, so it stops the stream with an xrun at every tick, and
logs:

  Period size (48 frames) of loopback device is not corresponding to timer
  resolution (999984 nsec = 48 frames) of card timer -1,4,0. Use period
  size of 48 frames for loopback device.

Multiply first, and say that the value has to be exact.

Tested on 7.4 under KVM: with the old formula 48 and 480 frames at 48000 Hz
and 441 frames at 44100 Hz get nothing but xruns, with the new one none.

Fixes: 8fad71b6771a ("Docs/sound: Add documentation for userspace-driven ALSA timers")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Chase Fiore <chasefiore@gmail.com>
---
 Documentation/sound/utimers.rst | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/sound/utimers.rst b/Documentation/sound/utimers.rst
index ec21567d3..a11d44064 100644
--- a/Documentation/sound/utimers.rst
+++ b/Documentation/sound/utimers.rst
@@ -118,8 +118,10 @@ Where ``utimer_id`` is the id of the timer you created with
 userspace-driven timers device (``SNDRV_TIMER_GLOBAL_UDRIVEN``).
 
 ``resolution`` for the userspace-driven ALSA timer used with snd-aloop
-should be calculated as ``1000000000ULL / frame_rate * period_size`` as
+should be calculated as ``1000000000ULL * period_size / frame_rate`` as
 the timer is going to tick every time a new period of frames is ready.
+Multiply before dividing: snd-aloop stops the stream if the resolution is
+not exactly the period time in nanoseconds, rounded down.
 
 After that, each time you trigger the timer with
 ``SNDRV_TIMER_IOCTL_TRIGGER`` the new period of data will be transferred
-- 
2.56.1

