Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648314;
	b=HoEKRrtPPxi9JOe0of1B03hOV//6IE0iEpDteGpVLnH4FmPKhMmOCfRVeVvGo0Hw1IFN
	 23FgkFpGNLTR1cBVtaiB+6el07iuSXGGigsZ1e2BsBCNTGL2hVMUMETG6LqTXooOFxJbG
	 o9pn2xpf5kas0MHQn4gL5rdYWlVRhG5o6TOGeUG6R40TgLt7gexCAsb8tDGNwOXCE2rP5
	 PHL5ynRH1i+h97zFy49moIu1k610gvZRKEcnnsJmRxNqRbKIz7i4YhV7t4KE+Ngfwu8ou
	 uFSpm/7nIij78EBMZAfpwHT6Ip0oOTQtzprIWvtYu7F1cJU0LEAQPY+wm4Rx7A0Yg6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648314;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rtxnpAK8fKe1y2PBxEoSvkhqW48QrtNbqAcUnnDeuMw=;
	b=L7sHjeJQwj8RBj292eBrM9GBZSP6PXc/DIqDilZqTdOzgAoQOx0vglz+8aU4Hl7C3nUN
	 556T3pZvQk8Mnd5wkbdxWVy4XtA550/z8uE/1GqdqpfadB/3KInpDC3rvKq4axHo6P8vw
	 e5KqivXraiqHsUFvY00BigB0pIANs3mVoIK0auh/U24/MVhwKqMBuogSW1R3eTyNFPN90
	 1D0DjDBbxgsi3wyBfXF6XtiUlsNhLqK+QHbdp1I4CUwqVsTuYMS3NnPuuueednwtQ7h9/
	 H/+BZx00OYX09k543gidXfRGf0MRlH2SIB/MpCHmWHdetYt3DyVA4LKMEPWsWOmFRWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqGbwcew;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E414606A31F;
	Mon,  7 Dec 2026 12:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqGbwcew
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5B981F00936;
	Mon,  7 Dec 2026 12:58:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648313;
	bh=rtxnpAK8fKe1y2PBxEoSvkhqW48QrtNbqAcUnnDeuMw=;
	h=From:To:Cc:Subject:Date;
	b=eqGbwcewUps7RkzzhDnJM4KQ8nkvVr3DfPgyG3ysEBs6WH237WkaLVlJ+ndp9usf/
	 9zCOv50bkue7gGhsuKhYgt4RueUbvwxap/sKJgwNgYD03GAAnOqWjBms2q9vttcdDl
	 l16N5ODfrOsc2wrJMYOvinQSzk3HRjxRfHCWTjf4amKDPhDVdHSkD0nAu3MQ2EV9qS
	 wFsR6ZhJX81B8oT1NRCwefSqUH7sJsOgBUHW4149G8o5/l+yWu2Q+mgH1Dt/4npjSC
	 IPf3r7Ws8DBlE7zFvSlFUZPW42NV7MsNbuIk41MJrByHo7dLxsuCpepdRK69TFz/Yr
	 tP37lqXI6Uhdg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	Abramo Bagnara <abramo@alsa-project.org>,
	Benny <benny@hostmobility.com>,
	Cen Zhang <zzzccc427@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	Mark Brown <broonie@kernel.org>,
	report to <alsa-devel@alsa-project.org>,
	Rob Hooft <hooft@chem.ruu.nl>,
	Takashi Iwai <tiwai@suse.com>,
	Uros Bizjak <uros@kss-loka.si>,
	Wesley Cheng <quic_wcheng@quicinc.com>
Subject: [PATCH 0/9] ALSA: Fix 9 critical bugs across usb-audio/qcom, opl3, and cs46xx
Date: Mon,  7 Dec 2026 12:57:30 +0000
Message-ID: <20261207125829.3434236-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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

These issues were reported by Sashiko.

This series addresses nine critical issues across Qualcomm USB audio
offload, OPL3, and CS46xx, grouped by driver.  The fixes cover QMI
handler termination and probe/remove ordering, QMI error unwinding,
multi-interface offload teardown, OPL3 4-op voice bounds and patch
table locking, and CS46xx DSP download bounds, module loading, and
capture hardware parameter validation.

Cc: Abramo Bagnara <abramo@alsa-project.org>
Cc: Benny <benny@hostmobility.com>
Cc: Cen Zhang <zzzccc427@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org
Cc: Mark Brown <broonie@kernel.org>
Cc: report to <alsa-devel@alsa-project.org>
Cc: Rob Hooft <hooft@chem.ruu.nl>
Cc: Takashi Iwai <tiwai@suse.com>
Cc: Uros Bizjak <uros@kss-loka.si>
Cc: Wesley Cheng <quic_wcheng@quicinc.com>

Lee Jones (9):
  ALSA: usb-audio: qcom: Terminate QMI message handler table
  ALSA: usb-audio: qcom: Fix QMI initialisation and teardown ordering
  ALSA: usb-audio: qcom: Fix error unwind in prepare_qmi_response()
  ALSA: usb-audio: qcom: Force final offload teardown on auxiliary
    remove
  ALSA: opl3: Reject 4-op voices beyond paired range in
    snd_opl3_note_on()
  ALSA: opl3: Synchronise patch table updates with voice_lock
  ALSA: cs46xx: Validate bank and range in DSP download helpers
  ALSA: cs46xx: Check shadow_and_reallocate_code() error in module load
  ALSA: cs46xx: Validate capture hw_params before binding hw_buf

 sound/drivers/opl3/opl3_lib.c     |  3 ++
 sound/drivers/opl3/opl3_midi.c    |  3 ++
 sound/drivers/opl3/opl3_seq.c     |  2 -
 sound/drivers/opl3/opl3_synth.c   | 36 ++++++++++---
 sound/pci/cs46xx/cs46xx_lib.c     | 33 ++++++++----
 sound/pci/cs46xx/dsp_spos.c       |  6 ++-
 sound/usb/qcom/qc_audio_offload.c | 89 +++++++++++++++++++------------
 7 files changed, 118 insertions(+), 54 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog

