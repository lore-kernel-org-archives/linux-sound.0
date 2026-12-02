Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196747;
	b=XyQWEZySd0MHZQBC+6LE/KcCe1ighSiaryQoZav0Hwmhoz7Z9h5rkrhRcNsDHH6zZwSH
	 bt99E9PoMhBpCoPBaudfewbomAd+YB8VyYwiMlz815tswHHrqPURTMAZlTafCBvSh/xEH
	 5JqFHID2dK9y61zg63hMEMigbPP+8m5/sEGFkAS/5TQYSwSMgq153eHuuq1MevMK5jH78
	 uvsBy5qYmFPAb7hzDCRRfQQDRvNwtCwEii9bEuIuqo9tuTVpTrTQOmyRZXpWMwA37I6UZ
	 dDyyt0mBFDM9gKXtjrXtreHfNylLV+0H6qYMHF2mjREo/Ou4v83fiEq2U3jAjpK/mBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/GM/4TFxy02urJ2Xjd6am6QVUSI6LeeUKzuxqWyuuJE=;
	b=ACCBqVMLeJuJ3L35BqNuYbEbhT/797KA42wBSbL73HIFGVGjK6Ocs75kkV6um34lN84B
	 QD2Uv9d/bKlcbyraMTWypTmfoz+DLXBOp1zua9+TzV23/QZEtsF/y4BLGMM0cOCoKK8JA
	 ijQq8UwgUhIPw8eohgpmLpwxtSqORG2wIevjS6B2Y55EC8Pbfd+g8Juxz93I3/Ijv2fJP
	 +in8Wi/g9+Ep1igE+IUg+k+IFb3W4cuKIQaAHRW6vjvZUovQ5J/HXRCXVrAS+Y2MYbUJL
	 iaqBbraTBl2JiU5YOCj9PRY6SecpIQdK5G4JGzjnjVmp85KxAz0xSCQWV/t4iqD4djA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Imj84kxS;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E096606A336
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 07:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E096606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Imj84kxS
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b5c3288e6cso5076321b3a.3
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 23:32:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196746; x=1796801546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/GM/4TFxy02urJ2Xjd6am6QVUSI6LeeUKzuxqWyuuJE=;
        b=Imj84kxSLu+/uXPLysLQHENGA8aNPO9aWutQMAPeZg1GMLWeAgI0GnsDLUulL5cSzR
         0L7rAVwmCupTQce0110Bq91iR9pmue+sA61+fMQAz6Ld6Sgav/gMeh1x3W2VwlETouZ4
         Z4ws76RoLy6HCuFzBgc07GYwaElnJQMqTA2lrpqcPlMwXA0fL/HcfRaXzJMH+Mcg0iX7
         8NjsjY88182X3amWO/Ro3sCAt5mAEyhkr0zGwD1o9HgrgSQELuFmXsJviOtjfIMsagdz
         QDj4aTEy6QUFXGpRAAkNs3JBVgyJEZoVcbTlX1Xxf1Go3NwANyDHXIrvdP5Ce6GrQ0T7
         5KcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196746; x=1796801546;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/GM/4TFxy02urJ2Xjd6am6QVUSI6LeeUKzuxqWyuuJE=;
        b=CQS7ayDW2isreBoD6Q6BggjWO1dtbsRMLEARAJfWnM4ekLl97YbgMjCwtzZafMLFIB
         UhYNvn7oBkKD2QOG5s3q4NNt8AYaxTehKbFAGabtnOWOwU2gkJwFciDFxhUv0BYUtTYF
         yYR5VUWwkVy4VcVGBHPlT8TaDTO57s3mC3XhxZ5r9RIEwYwENTWuT8W/xODS8iu47DZ9
         PPdFhMQetz75NCibzdxhk0/rn+ggsoNXZoa+XbzRA34r3AB3OECAD/+Mw5TG8fD4cX59
         tZXc4DEVm2+aaKNR9iHEHpVhFDPzUwV09uhVoX+rLv2CY8A+uxBf4tbX1tU71xae/8qx
         tRrA==
X-Forwarded-Encrypted: i=1; AL+hErF1YOdrtqSpboazCGN2rBVdW6XxXw1bgmF/044d76VzJvH4qPR+5ZvmTtyI0KuPfaUwC57MnvdShh40Ug==@vger.kernel.org
X-Gm-Message-State: APuU4Z83zaqLlDrHJfyjTk/mmqeaN2q8XLxK6Et6scxl6jAiaaQqGr1Y
	XugLDpCsE0dWRGOIJOG4xKdryrEXEn3Ghg349KXWxMFXIQd4V4x06dXy9y8uyOkDXpk=
X-Gm-Gg: AZFdTZewVSoda3Dxd2aSuMNjBQzSUFzRxVhgCBGm6iNtBH5a7LP9T7QLoeILAnj/FAz
	y/zWp92IACyHXNyDH9Sqta/vf66fXUbfKH6Ht6w0BAKS2/VE5V2y02MsBTYIlaVEGrv85FwC75u
	XswlajiIaHUX1HWpfKXfUReUJKfyZ71Pj0dulsrfGManHWN14IxLkfRJHauNZ3tA7V7/TlklMdP
	+NPn4m+bQvu5vjZEyKU+qxRpB20pNnhT+1GheAjnCPhG1B++8OC3M+r+XVGXEnj2HOr5dWdYNHn
	FL6aRKtAAOLxhyYE4V2mftWyiq923MuXDnSYudP4C4a5FNfGTUTc9NzGxGVgqAtaNsowYOiwcC/
	9tlLcxWrxlB/UfQ/fgC/s0ReuVEFTOHllvuwgznNwd+91pwMELTjQcGfNQUH1GgO7sQCUOEEJQG
	VIyfEVhAwkfUqks5daUYeDQDEmuvwVqJPy4fDbmXhSk6OwbQRD8P2TXZkS+1PzP/Aw8GcE2tCIt
	XR7zLXjz6R6+HKjC7xyrjnVLyupDrqzNAvn8tb4eb3zXuE78wTtqhnhLFiTQuh+YGj4NisFB7UT
	DfCQlqHcoQcmrXyv2Yjrkv3kf5hFp83mxGBmD6jnW/rLQlTWGTPqHJ+25EC6nw9GgBSuSKYTTz0
	Qtv1J1/6cJv8eeG7u8JJGCxYbjTKfSZzfS/K/m15t
X-Received: by 2002:a05:6a00:3c88:b0:8c7:c13f:9ad8 with SMTP id d2e1a72fcca58-8c87c85ef62mr35621994b3a.30.1796196745804;
        Tue, 01 Dec 2026 23:32:25 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87392d408sm21170107b3a.44.2026.12.01.23.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:32:25 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Mark Brown <broonie@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH 0/4] ALSA: seq: ump: Fix a program change and test more conversions
Date: Wed,  2 Dec 2026 16:32:11 +0900
Message-ID: <20261202073215.2588603-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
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

While adding tests for the sequencer UMP conversion of program changes,
SysEx and system messages, I found that a MIDI 2.0 program change with
a bank reaches a UMP MIDI 1.0 client with the bank LSB still in its
reserved byte. Patch 1 fixes it.

Patches 2-4 extend seq-ump-test. The tests cover conversions that
earlier commits fixed, and reverting any of the commits they name makes
at least one of them fail. ump_midi2_to_midi1_program in patch 2 also
needs patch 1. All 38 tests pass on sound/for-next with patch 1, run
under QEMU.

Prepared with Claude Code (Claude Opus 5.5).

HyeongJun An (4):
  ALSA: seq: ump: Don't leave the bank LSB in a MIDI 1.0 program change
  selftests/alsa: Test the sequencer UMP bank and program change
    conversion
  selftests/alsa: Test the sequencer UMP SysEx conversion
  selftests/alsa: Test the sequencer UMP system message conversion

 sound/core/seq/seq_ump_convert.c            |   1 +
 tools/testing/selftests/alsa/seq-ump-test.c | 159 +++++++++++++++++++-
 2 files changed, 158 insertions(+), 2 deletions(-)

-- 
2.43.0

