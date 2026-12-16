Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436452;
	b=V1FK68uHPgV49g+LDzhniFgCzLjsv5FMwfJ2PV9JbBpPHnixZa6rbU1u5x8Q57yN+5GR
	 aOMzsN0nBKP1Zqbhm1U1r/XdQXUjdFxDhQrxNvU6Ml8UIyJSL5dyNNFruf5potAvkFAkp
	 eMZa/foAGReeeLqtAQ/ZG0kd/CAGuXaTZNwsbcQvrkEoovYVYtOQGl/fbB4DajUGoBYCL
	 H4/0y3qHYkLYhj/kwYDsWPQTJFx85LCVRtiDGG8J8HuS+72sLl5/v5ogfI6ZvkKXrecPm
	 BV6lnX/sNP9Wee0OSPugKVxX8VAxXB0GOdl7kn0r3Y3GJJW4+K/T6Kvlz8z+IdOL5gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436452;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=La2K/F/gYIdXfN8qBJ/fjqQ9lgTe5tzgIF7OndulnUY=;
	b=mWAOAtwAbG9YVDwelYHulH29J1/1XeK/sU2VXv4umtcyLdlnzzx83+ApXwgcdaA28H+f
	 znSpH57XtLMZ01m+777aVFh7TAeOVUrULrFwL1BzKF9ECg8ckAqgMnZVnpw/QGWql1+lu
	 FgQAuJ90mlwfjP5XInnNec5YOZGZKYJuvRP4HFRCo7Y7dtIjJ7q1QGb11BFYIT8y037Kj
	 puVrpwCylX8sbuaHWNJThtUHQ9jKxTO3NZGI/g2leyrS7m+LT+hcfrm4aQP5n22/PbVvg
	 SLrv4WDxk0gVR8twqezWO6m6/5yKtEGDmI+aGyQYAdVCmECuvcOXFHDzZ0oBfHAp7IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oHYutBlC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEFCC606A321
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 15:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oHYutBlC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CAB71F00936;
	Wed, 16 Dec 2026 15:54:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436452;
	bh=La2K/F/gYIdXfN8qBJ/fjqQ9lgTe5tzgIF7OndulnUY=;
	h=From:To:Cc:Subject:Date;
	b=oHYutBlCDWybxQ1cLtRPzGFlaDu9IJplnMaBEE8QpGMS/Ix8eR1Kbm75zVOYkB2zp
	 7vQi5I5xokfl75y36u8GWXh39rkv2md7QTg+33DElxj4v2YVzq459HtShiEGW/mSJp
	 MvEZ5da7+WSM/1Ob33zegcj5a18lT+aWg0ZF3H0UqpshuxSeNm6rcxkfRW23GTbHL2
	 3rgyynPe+LlcfsiJIx2VmauBASXNBEbVPJ5haLnIJB59Cc0TMwygZgT0YVqgAuU5va
	 LumVEWkui/Uv6zdHt/LOQdheZRg3UpARIZl/sBF4dBK+hnMo+UJrA5Md41ZNmd6LPH
	 I/j4O832xjIFA==
From: Sasha Levin <sashal@kernel.org>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: seq: Send the UMP client name change event in atomic mode
Date: Wed, 16 Dec 2026 10:54:10 -0500
Message-ID: <20261216155411.898456-1-sashal@kernel.org>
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

A USB MIDI 2.0 device whose Endpoint name is 64 characters or longer
makes the kernel take a sleeping lock in atomic context each time it
sends an Endpoint info, device info, name or product id message after
probe, for example in reply to an Endpoint Discovery request from user
space, as long as some client is subscribed to the sequencer System
announce port.

These stream messages are handled in snd_ump_receive(), which the USB
driver calls from the URB completion handler with ep->lock held.
seq_ump_notify_ep_change() sends the UMP EP change event in atomic mode,
but when the UMP name differs from the sequencer client name it sends
the client change event through snd_seq_system_client_ev_client_change(),
which is not atomic, so __deliver_to_subscribers() takes the
grp->list_mutex rwsem. The sequencer client name is 64 bytes and the
rawmidi name 80, so for a long Endpoint name the two never match and
every such message hits this. A device that renames itself hits it once.

  BUG: sleeping function called from invalid context at kernel/locking/rwsem.c:1708
  in_atomic(): 1, irqs_disabled(): 1, non_block: 0, pid: 0, name: swapper/0
  preempt_count: 102, expected: 0
  locks held by swapper/0/0: 2, on CPU#0:
   #0: ffff88800c8b68a8 (&ep->lock#2){..-.}-{3:3}, at: input_urb_complete+0x69/0x2d0
   #1: ffffffff9405d7f8 (ump_seq_srcu){...-}-{0:0}, at: seq_notify_ep_change+0x3d/0x130
  Call Trace:
   <IRQ>
   dump_stack_lvl+0x54/0x70
   __might_resched+0x339/0x490
   down_read_nested+0x28/0x320
   __deliver_to_subscribers+0x140/0x660
   snd_seq_deliver_event+0xf9/0x420
   snd_seq_kernel_client_dispatch+0x13b/0x2f0
   snd_seq_system_broadcast+0x83/0xb0
   seq_ump_notify_ep_change+0xd4/0x130
   seq_notify_ep_change+0xd0/0x130
   snd_ump_receive+0x126e/0x2610
   input_urb_complete+0x159/0x2d0
   __usb_hcd_giveback_urb+0x223/0x370
   dummy_timer+0xab3/0x3e00
   __hrtimer_run_queues+0x474/0x940
   hrtimer_run_softirq+0x186/0x440
   handle_softirqs+0x263/0x810

seq_ump_notify_ep_change() is only called from the UMP input path, so
send the client change event in atomic mode, like the UMP EP change
event right before it.

Found while reading the code around a lockdep report from slockdep.

Fixes: 3ab4a3199c78 ("ALSA: seq: Notify UMP EP and FB changes")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/core/seq/seq_ump_client.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/core/seq/seq_ump_client.c b/sound/core/seq/seq_ump_client.c
index ca9dcec198832..092bd9b357815 100644
--- a/sound/core/seq/seq_ump_client.c
+++ b/sound/core/seq/seq_ump_client.c
@@ -428,7 +428,8 @@ static int seq_ump_notify_ep_change(struct snd_ump_endpoint *ump)
 	/* update sequencer client name if needed */
 	if (*ump->core.name && strcmp(ump->core.name, cptr->name)) {
 		strscpy(cptr->name, ump->core.name, sizeof(cptr->name));
-		snd_seq_system_client_ev_client_change(client_id);
+		snd_seq_system_broadcast(client_id, 0,
+					 SNDRV_SEQ_EVENT_CLIENT_CHANGE, true);
 	}
 
 	snd_seq_kernel_client_put(cptr);
-- 
2.53.0

