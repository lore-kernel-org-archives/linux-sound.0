Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.6.129.82
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185426;
	b=R8dc9FfJXjZI08eBbicW8oBkrNF2lXfmBzeUV2DTvXQ4EnWGXxtw7q01Hosp0/aaQ0vl
	 T+GIvyfUvkQhK0YRO8PsmcA3etw98VoeYyxCA/VUN9V3EccFH0vAA/8oZDvtTqzRHvEw+
	 iDxb4vsFZg7Q/0tVJau37VaiLqjXAJNJm7t4tkvaVt0nQcgSyLf21GcQTKVFii7d2a4Ev
	 gb37e8/95thoOEK2UIll7kPxQVQ8CYl5OS7dsYFqG8/eHurPcrn1rxRY+sIL0wUNKGQR/
	 DgJPIXVhZxuCfYGSuVTeBOvZZ67091BnI0Y97X9dUpmXV/FDw55wx9JTXT7aIOG1Ixg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185426;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x09+deCcP8Ti6mKG+3p6JB1LtkTFb37VtRYwqjHjRE4=;
	b=e91gGFAOL2wZJtKcYGipn4TnJUf0iVAYJS1Ijd51oj5JLaPVTE08f/IOiS3gXZpeEE1Y
	 Y7Y2aoGbEL6WnpcXE8E8zO3mYdeDJv1joc5FZGng+z6B+DvtpmrVo5li+l/smexZ18tt4
	 x9hLdSCVhCWvLclfxKEPzLf06c7zY6H1bZeO22jh+EVJFt6qTaKLVW6So4LjX3Xh/FPbf
	 bRevQtTaq0rpOkb4Nj6fUM2rl9jP+0ZRgzrIbNuxkvYDGGF1c53pCrkfaYXcT7XNTnjBG
	 5T/Z0EYQ0Z1QaUKfpIMyT4kH5+vkbCjFA4Lk6S5U9ioXnkN7CkC7+vFeRidvP//f5Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=QyLSJbcy;
	arc=none smtp.remote-ip=74.6.129.82
Received: from sonic317-27.consmr.mail.bf2.yahoo.com (sonic317-27.consmr.mail.bf2.yahoo.com [74.6.129.82])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED87606A332
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 04:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ED87606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=QyLSJbcy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796185424; bh=x09+deCcP8Ti6mKG+3p6JB1LtkTFb37VtRYwqjHjRE4=; h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type; b=QyLSJbcyLWdTAhLgjVZ/S/h+NSqjySzFb/R55RsKoxPoaYPKQM4/GB35HIzN7W7bU2W9IVvSqpNgogZl5WMYqMSyFNCYQ1pXvLqe9O7OL537sB8UKSXc1o7mL0HVnG9f2g0KTCT2NuIoZ3l+3OLIf1KjNg9nuFNhpYiMAj22kVz9NdCt5eHXoX/C7GGB474FwbGho15KNzk0vzPzbXMiTxmOfriwQQ9jiQlvH0Rm6JwT21UYPX4OJyqHs28rHHUA2IRu+VRx/BwCS6BjiHWG5nl6OdnJbEG03F38Q8+RfnyK6lVUSkXnY2ixzV6yGuxcyNsCwAvJTUuI2k/RfUWNYA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796185424; bh=8nqrVgbX+B7Sf3Te9PJfzemeK12MA4ZyMhPKuMMjU+S=; h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=BLPwS0rMsja9nwlM95Q/oQD7xLFMouGVsLe9fA+44ne8jkThBKOziBPL+UQjTRh4u1B8vgZR9B3ReJKNb5dgnCYdhqVT8yS3sIVJry0QQtsXniy1MP9rST/d4cQ0oq6qoM9MFl4ARS5E8bQDpAGGR/NR8WJPXX0QNe/MXEOps+9YpdOXHujxI5G67lDpl4fbOeZoPXirCFuYtwWXwWDzo9pgqrN4fZX8u0bvXCow64HNMKL9aq4ATuirQYOR9mdcAmhAuAdZ6BW2+8l88eXpReYiNVT4s1mUxyUc2IwiTu/IH/mVcz/8bZvPIa6U7kyWULG8ol+St9bAA4mBAQCt6A==
X-YMail-OSG: HwhtE6oVM1mGti.DsFd9IoBQKriIFCx6Y9w5b5EV9en2ugZpPedBeSb_z2rM71C
 zB3IrMQfeybX0XVJmxPC_F5qRh7lvUrX4ZQBHk0j3cwNprQw8E8jGHStvjHQPqQY5KgD9vNOHYKc
 7EJpp4UVXlt4vyvDpRo1__uUbQkwSXcDINa1iwbmVoIe2WyMtnGnB_MqOLwnXM0rYykbzKidQgDI
 iyj036a49LYVnVqWngSV_D_j8B158SLbclYRVPKc6Olv7UfQsh2LANIFUDJ.vy1OJR_By05qnSup
 AlR6dELdDLTvasg3N.cRbsA1XpAnwc8Mv6pXC.5XPNmiBqk13svRrMIsLpA45Vb8deDz0xRSWxmv
 At4cqggrQEKZpIfDJQ5zgd8KbeOKuMRDQE_Vw626TJbtPdqcwcdR6LXXTk3fLXbB.PA8cHx0jzcn
 hvpVkSqwYmoFP7GdilM3EGOaYq0SC3L7Q8XqqXv2SPSFMJGFw6w2csHOCC7ItGE2tvNW23M_ap3D
 4SB5p4zOcJJ83J4xfIzi9ivmhOQDQ0236mCgRw54IgHXdykT5TQ5SR0vohZgyf_YBNCBD.fj.ffX
 BjeKH6GC7C0muCHLYwB9JPIUKpM9_WlpjeJ7xDzDFMOHa.G9X3BxcGNONHCu_E84FUQ6g2e16N.m
 DBjpbnFXkNTmE8XM2gbpHKsKoYxdDp27NyuKrz71DIndtzFyxBgJn69E5zyAcn1RrZKMCho_gb.d
 Ki_KyeytflyeRRc11QoymhzCEMIwS0b1aQbF44XPBS3cSY7jKIyznnD4dBRcmPQrcwSBJ8JgT6i6
 P6aHChtByeqB_GA9xsThzgLaRGh16eDzwzDs2WjCET7BxAYUGFaxM3talummrwmCpV4vIU5MQYBT
 5Ws_0Zu9wYZzOZhfQLd.Sz3jN5DXzKov443c7HIwEGtnWb7cHcgp2cIKqmbZxILvok8zwGJfCtzq
 trTS_99nvuvzy0eG4Za2fy1pBXTDWHr_MKevchNqm_Lqb5rEYAsl6E4AJ6bPF0ncpMYJZjyr_yJD
 0Wny7FwwT6OmQa8ISE5Toe4nVoL14_SUSnTysoUC0rSh6yp1RdRy.XN5oh8NgQGnYHmykEwrG2Yl
 N.5RYhVXCShkjyOwsmI11jiOuNk7cFnZmhLeTC5z0dEgc8FcsWFRcDbZrJAg.e09ye5fo6V5uh_4
 i8oZAIMTpMVtr4KiddmFcYsmPce8DTuezH3e6GAcx29I9VZWOPsVbzAchZ4XBVJmgl3bXtrso64l
 EBCQ89_PueGI5jqUNaA5Eh6PLiDKRUwP4KgEJdp8k13klIRgYtuHznwej8D6ptcoJqfLyj8YGFLI
 JBAY8fBtpxlC8tGW2O2dxzvHUMNFUOp1iDAa.uOwQr1aZZOZyfWV8SaWB7aBbcHvlteYoGhjEWSb
 yMAgdRPkmqcxEgfpg76RLraONJsdrz9l4TMrTj.4DGd7DHeHWrGNWuaHnOOG7s1AyG_6kfe7yD7G
 81_wb61tbeHyoeoUzCo1NSzzLYQ8Ididum8GQG9F5DC9qY3VceZxbRi3Ccycj5lU4nTzhENAWEeH
 60AVFeIvJ8qt_ypklsZaYZz_wP7VwxqZLycniKjpIEGHgPgZevgo6V6ZqdRt8fTprHJHDrS1Y5_I
 CnqCEwVMdJySzMUcQh4rjVfFpD_pJHadQH8ZhnN0Eadp.VoN0itPC3gU8RZ1qPSMFj.aQA2Nvrpx
 Kn_sUYI7MTBCfFHCCkOmJPxXB1vBp.YhRUkn5rknsyIxlUiU1gU_NaA0V1uoHLCX.17TydENre1b
 xB.ld604OJ4bcyDRFWBHfUCVcfSNB9tkiyGxsxdU_Isp1I1G5_3qWtsZ9JCKojYp_7X6skJs0HgV
 qlUQqEqIDH_ba0.xH5W3iFniMR0jBokGZjzcTit4lTUzuXVwb9zaLyKVUVsFHzCl5KUiBl_UCohA
 zQ9NLBZ_hCdGRO6ESJTk8nqwU2NF_6mVaj_QoJ5Vrj2squ4hJHLQxp89UfAlsw_Erg6x3XC_Nv.E
 SnRqqBGE8u66wGLxeunl9SU5p2jkE_Tsy9QNdjxmP1mS6iArfkpGZdQi5WMyQns4oF4HMYPuvmIG
 no.Zvu9KREUPUg_PzTQG4ZXNwD4fUMmdUcv5jECEScULGNB0m3B2NENyzycZrn3dA9UUh_qgmECx
 Rr9NEwBvbsGCdOkUBSXcxo9mNjSHD3IttythwjLbLwF9g7k5B4SPOUXZ2OXAuzbdZB8XW..3vYfA
 WbgXYqwbntHdsUJtEZ8yTV.XbCz079RbkRjUYqqBS9s6DuU1JaqFdB8lP1VpOmuGS4zsi9SgAauq
 PMTjYwxcnf0mF8wHZ926.
X-Sonic-MF: <miles.ramage@yahoo.com>
X-Sonic-ID: 29a8eb1a-1a3b-449d-897a-6ba1d2d3cce8
Received: from sonic.gate.mail.ne1.yahoo.com by sonic317.consmr.mail.bf2.yahoo.com with HTTP; Wed, 2 Dec 2026 04:23:44 +0000
Received: by hermes--production-ne1-768f77cf86-d49lr (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID b4832c03f7603fc3738aaf23d9537159;
          Wed, 02 Dec 2026 04:23:39 +0000 (UTC)
From: Miles Ramage <miles.ramage@yahoo.com>
To: Nicholas Johnson <nicholas.johnson-opensource@outlook.com.au>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jamie Steele <steele.jamie1991@gmail.com>,
	Miles Ramage <miles.ramage@yahoo.com>
Subject: [RFC PATCH 5/5] ALSA: quantum: let a second direction attach to a running stream
Date: Tue,  1 Dec 2026 22:22:31 -0600
Message-ID: <20261202042231.42930-6-miles.ramage@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202042231.42930-1-miles.ramage@yahoo.com>
References: <59ad0f62-dd4c-4d42-b50a-ab91bf469fb7@gmail.com>
 <20261202042231.42930-1-miles.ramage@yahoo.com>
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

When one direction starts while the other is already running, the
joining substream is held at position zero until the IRQ thread sees
the hardware ring at frame zero. The position is sampled in the
threaded handler, a few frames after the interrupt, so it is rarely
exactly zero, and the joining stream can wait indefinitely. ALSA then
times out after 100 ms:

  arecord -D hw:Quantum2626 -c 18 -r 96000 -f S32_LE \
          --period-size=512 --buffer-size=2048 -d 5 t.wav &
  speaker-test -D hw:Quantum2626 -c 18 -r 96000 -F S32_LE -t sine
  arecord: pcm_read:2285: read error: Input/output error

  snd-quantum: pcm trigger: playback cmd=1 ... configured=0x3 play=1
  snd-quantum: pcm trigger: capture cmd=1 ... configured=0x3 play=1 cap=1
  snd-quantum: pcm trigger: capture cmd=0 state=3 ...   (105 ms later)

Detect the wrap from the cycle counter instead, and start the joining
stream's period accumulator at the frames already past zero.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Miles Ramage <miles.ramage@yahoo.com>
---
 sound/pci/quantum/quantum.h      |  1 +
 sound/pci/quantum/quantum_dma.c  |  3 +++
 sound/pci/quantum/quantum_main.c | 12 +++++++++---
 3 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/sound/pci/quantum/quantum.h b/sound/pci/quantum/quantum.h
index d2d1527..40180ba 100644
--- a/sound/pci/quantum/quantum.h
+++ b/sound/pci/quantum/quantum.h
@@ -278,6 +278,7 @@ struct quantum_chip {
 	u32 last_dma_pos;
 	bool dma_position_valid;
 	u32 dma_cycle_count;
+	bool dma_wrapped;	/* last update crossed ring frame zero */
 	u32 period_frames;
 	u32 buffer_frames;
 	u32 current_sample_rate;
diff --git a/sound/pci/quantum/quantum_dma.c b/sound/pci/quantum/quantum_dma.c
index 8d56c29..5ac2fa5 100644
--- a/sound/pci/quantum/quantum_dma.c
+++ b/sound/pci/quantum/quantum_dma.c
@@ -696,6 +696,7 @@ int quantum_start_dma(struct quantum_chip *chip)
 	 */
 	chip->last_dma_pos = 0;
 	chip->dma_cycle_count = 0;
+	chip->dma_wrapped = false;
 	WRITE_ONCE(chip->dma_position_valid, true);
 	chip->dma_elapsed_frames = 0;
 	chip->dma_pending_frames = 0;
@@ -796,6 +797,7 @@ void quantum_update_dma_position(struct quantum_chip *chip)
 	raw = quantum_read32(chip, QUANTUM_REG_DMA_POSITION);
 	pos = raw & 0x000fffff;
 	cycle = raw >> 20;
+	chip->dma_wrapped = false;
 	if (!chip->dma_ring_frames || pos >= chip->dma_ring_frames) {
 		dev_warn_ratelimited(&chip->pci->dev,
 				     "invalid DMA position: raw=0x%08x ring=%u\n",
@@ -828,6 +830,7 @@ void quantum_update_dma_position(struct quantum_chip *chip)
 			raw, delta);
 		delta = chip->dma_quantum_frames;
 	}
+	chip->dma_wrapped = cycle_delta != 0;
 	chip->last_dma_pos = pos;
 	chip->dma_cycle_count = cycle;
 	chip->dma_elapsed_frames = delta;
diff --git a/sound/pci/quantum/quantum_main.c b/sound/pci/quantum/quantum_main.c
index c7c73e8..f8efdf6 100644
--- a/sound/pci/quantum/quantum_main.c
+++ b/sound/pci/quantum/quantum_main.c
@@ -426,11 +426,15 @@ static void quantum_process_audio(struct quantum_chip *chip)
 				 * Playback restarted while capture kept the shared DMA
 				 * engine running.  Wait until the hardware ring returns
 				 * to frame zero so ALSA and the device agree on the
-				 * restarted stream's initial position.
+				 * restarted stream's initial position.  The position is
+				 * sampled a few frames late, so detect the wrap from
+				 * the cycle counter and count the frames since zero.
 				 */
 				chip->playback_period_accum = 0;
-				if (!chip->last_dma_pos)
+				if (chip->dma_wrapped) {
 					chip->playback_attach_pending = false;
+					chip->playback_period_accum = chip->last_dma_pos;
+				}
 			} else {
 				chip->playback_period_accum += elapsed;
 				playback_periods_to_fire =
@@ -447,8 +451,10 @@ static void quantum_process_audio(struct quantum_chip *chip)
 			if (chip->capture_attach_pending) {
 				/* Same ring-zero attach logic as playback, above. */
 				chip->capture_period_accum = 0;
-				if (!chip->last_dma_pos)
+				if (chip->dma_wrapped) {
 					chip->capture_attach_pending = false;
+					chip->capture_period_accum = chip->last_dma_pos;
+				}
 			} else {
 				chip->capture_period_accum += elapsed;
 				capture_periods_to_fire =
-- 
2.56.1

