Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024517;
	b=Dq56dI2iiGDuXuUxwZKPONy27Rt04O1RvLsLNZFZtsqWloKSeI/qWX+BK9sP60w7kTyG
	 OGujpXGNZRpSFkOTGWPdfVxEfb1cgusU2du0E/YyyfynKaQ/mWJKJYG5YMz9IWcTK/PiM
	 LgmcXTiIkbmY93LhvJpUppFa4kzRY+QBIo/rf5GNCLcuHYmLypTm4QFybXF/pvlJkGBWr
	 QQsuDQQGiXn3E6NEEB8Dh+Rqzmq0x2vErrsGcrogh3ajvEvQT5VFtdoNf2OKNo1gla7Gx
	 knhgM3cQBDb0R5bvHPYIutt/2mHaBK0r3lT7BuzbQX1SG+wAEp8orsOfxVfwm6ByQQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024517;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7UlboD2pYr+xyLC4QDI4/9VA4BQKAj2L/BcPINwQR0g=;
	b=dJn3lgvZSSmoq/o6Sn49u7BYuCKUaHvZSKyuNQI8DPgpxQjidluVzBe5ZCOcae6Z9RNI
	 JkOCZeEE3m9oYBXYx9QTqLNULIQC8VM/rZlBhmP/fa6VoYlSPS0c8n0wEKcWQUBGs31AS
	 TNOwq8p7j5Q+o+pfUu9vc5d8ibusWcPS1n6vGws2aiwY0vk2ldljuTo1ZYUzRz1CmltRU
	 aGvLvo/5jYVSJyxKSOh0Kd9p+8qMd1Gk31RM+qEMYEPY6SYTUbprI0FWL8HZzk50x/qjP
	 LYAbiRZyefZDu3obfK3XNLOkhvGka0lTlgDqmxuz/37/8vEzQy6uF9Y5zi7woQFPpIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Mr6zFL5e;
	arc=none smtp.remote-ip=91.218.175.194
Received: from mta0.migadu.com (out-194.mta0.migadu.com [91.218.175.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF6BB606A327
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 07:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF6BB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Mr6zFL5e
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cRFgDkyPEjZIPT+p0Xtf/OD6PS0Fc561F1mVPTB5tSE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796024514; v=1; x=1796629314;
 b=Mr6zFL5e6GyTRT+6UNNjnALWWvccgSBORkpSCVZ4j6O8gQSM899YP3OKRu2pj9DWDK/lLxz3
 +TOdKVgxbqjlEqVrJn6CREVSAkRT9ae/WwJI7jrKC2xfkN1SCQReUxiQNJmr11yxbI7fx8zacOp
 t+rf8VsAeZ8tyDaPUMHulrdo=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 12098f572db6d5cb;
	Mon, 30 Nov 2026 07:41:54 +0000
X-Mizu-Trace-ID: 12098f572db6d5cb
X-Migadu-Flow: FLOW_OUT
From: Hao Ge <hao.ge@linux.dev>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hao Ge <hao.ge@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: pcm: derive the audio timestamp for the DEFAULT type
Date: Mon, 30 Nov 2026 15:41:44 +0800
Message-Id: <20261130074144.120573-1-hao.ge@linux.dev>
X-Mailer: git-send-email 2.25.1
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

snd_pcm_update_hw_ptr0() calls ->get_time_info() only when
audio_tstamp_config.type_requested is not DEFAULT, while
update_audio_tstamp() derives the timestamp from the buffer position
only when audio_tstamp_report.actual_type is DEFAULT. The two
conditions do not line up for a stream that requests the DEFAULT
type. The callback is never called for such a stream, so actual_type
stays at SNDRV_PCM_AUDIO_TSTAMP_TYPE_COMPAT, the zero value a
kzalloc'ed runtime starts with, and update_audio_tstamp() reads the
local audio_tstamp that was never written. This path never reaches a
driver, so it cannot be fixed driver-side.

  BUG: KMSAN: uninit-value in update_audio_tstamp+0x728/0x880 [snd_pcm]
   update_audio_tstamp+0x728/0x880 [snd_pcm]
   snd_pcm_update_hw_ptr0+0x189c/0x1c50 [snd_pcm]
   snd_pcm_delay+0x258/0x890 [snd_pcm]
   snd_pcm_common_ioctl+0x2ef/0xbc0 [snd_pcm]
   snd_pcm_ioctl+0x72/0xd0 [snd_pcm]
   __se_sys_ioctl+0x1be/0x340
   do_syscall_64+0x138/0x4b0
   entry_SYSCALL_64_after_hwframe+0x76/0x7e
  Local variable audio_tstamp created at:
   snd_pcm_update_hw_ptr0+0x9f/0x1c50 [snd_pcm]

The reports come from a PipeWire stream querying
SNDRV_PCM_IOCTL_DELAY and SNDRV_PCM_IOCTL_STATUS64, and from the
period elapsed interrupt.

Also take the requested type into account in
update_audio_tstamp(), and derive the timestamp from the buffer
position when the caller asked for DEFAULT, which is what the type
means.

Fixes: 4eeaaeaea1ce ("ALSA: core: add hooks for audio timestamps")
Cc: stable@vger.kernel.org
Signed-off-by: Hao Ge <hao.ge@linux.dev>
---
 sound/core/pcm_lib.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/core/pcm_lib.c b/sound/core/pcm_lib.c
index bb16738bb591..a243a91f9489 100644
--- a/sound/core/pcm_lib.c
+++ b/sound/core/pcm_lib.c
@@ -245,6 +245,8 @@ static void update_audio_tstamp(struct snd_pcm_substream *substream,
 		return;
 
 	if (!(substream->ops->get_time_info) ||
+		(runtime->audio_tstamp_config.type_requested ==
+			SNDRV_PCM_AUDIO_TSTAMP_TYPE_DEFAULT) ||
 		(runtime->audio_tstamp_report.actual_type ==
 			SNDRV_PCM_AUDIO_TSTAMP_TYPE_DEFAULT)) {
 
-- 
2.25.1

