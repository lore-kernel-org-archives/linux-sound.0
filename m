Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001207;
	b=dtqjz4m/1luHDdo2TNqnSqHkxGUhEhnxBF3YfZVllNGuTkoUnRpFYyDBKw2NQD2tsQy6
	 u45VyI6aO8pNjoeALeZV8Q4hZlkBirgOyqMxV4iMwH3lux47/b4CThLqiCJ0qdSsv9lb1
	 phsZ1nkLwBp5t3CsKx12g2JQFTZik4WZkPWaj0AAvpBJ93n48Qn4lQjXKCyUwr+TfMZuG
	 0/tNyk262rgyLKuaOJ8WIQKQ1IBseGIAX6AKdTLXMxDQLDEtnYJ6mtcIk3BD5rzYRETxR
	 ODx1rSPtYtoyzGEeX7qWwfqcDmbynLj5szELNaMnzU3/HZB5t+myZPHJMqN2iYaHOMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001207;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=DeAtqBezKkc6h0DcqL58INvR79vwL4Qg9cM/0OpaLnc=;
	b=Z2oHBRWY549Z63WbB95sRZi8Yhp0mJo/RW/3rFru1MJH/8dPPJgZ5w6NDuoJhAT29ziA
	 FGNHxujv0OgyUXRbJ1G2Y3CpriH1gtMi3Mqjo0BSOmOXI2P/IyJ3zyU4i/IIM8BTbOvd4
	 E5nWedubn3oVg1qR9l2p/NE4LPf1zoAvn8RDk70rQx0gjAWWPEHPUW48pYXsHF3TSU8Kx
	 15BrC0g77xckT21un/3gk7mLngDz+w5OaeMYkVcHQoV1kE1VVs4+QFhG/GvXbr66xeQl7
	 saAaVfWcQWfSCiIk335LgynKykW/Rv4qwPE2O1l0ZQVSzrkXTDcEBeA5av94XYBBpKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=LBuxHu1v;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=wuwPy9oc;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=LBuxHu1v;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=wuwPy9oc;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8E5606A32D
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 15:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A8E5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=LBuxHu1v;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=wuwPy9oc;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=LBuxHu1v;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=wuwPy9oc
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id AEDDF1F457;
	Fri, 11 Dec 2026 15:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797001204; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=DeAtqBezKkc6h0DcqL58INvR79vwL4Qg9cM/0OpaLnc=;
	b=LBuxHu1v451Z209iYHEZ5E99BkzqpG6+oo3UVQGp51hIiZ1mCtLlR8tG1zB8UUxvurdVc2
	XnZ73kGh0KcoMU9dhw2KEpxNlN7tcljTSobJ2EaSBtp26DYp4Dd570UIWfIKoQGGFvtulx
	K3UcL1rJt8lDgCAUVbXTdRPOxTMtGkQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797001204;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=DeAtqBezKkc6h0DcqL58INvR79vwL4Qg9cM/0OpaLnc=;
	b=wuwPy9ocXjfw3a+mg1pQc/bZDp0s0qNXAUAmEn5SCwBlgZGDJ9p1MQOOUofynu+GLIu30z
	aiz+idHx0bFbO2Bw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797001204; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=DeAtqBezKkc6h0DcqL58INvR79vwL4Qg9cM/0OpaLnc=;
	b=LBuxHu1v451Z209iYHEZ5E99BkzqpG6+oo3UVQGp51hIiZ1mCtLlR8tG1zB8UUxvurdVc2
	XnZ73kGh0KcoMU9dhw2KEpxNlN7tcljTSobJ2EaSBtp26DYp4Dd570UIWfIKoQGGFvtulx
	K3UcL1rJt8lDgCAUVbXTdRPOxTMtGkQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797001204;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=DeAtqBezKkc6h0DcqL58INvR79vwL4Qg9cM/0OpaLnc=;
	b=wuwPy9ocXjfw3a+mg1pQc/bZDp0s0qNXAUAmEn5SCwBlgZGDJ9p1MQOOUofynu+GLIu30z
	aiz+idHx0bFbO2Bw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7B643134D6;
	Fri, 11 Dec 2026 15:00:04 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id DDNOFfQPHGtdKgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Fri, 11 Dec 2026 15:00:04 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v2] ALSA: pcm: oss: Fix inconsistent runtime->oss.period_ptr
Date: Fri, 11 Dec 2026 16:00:00 +0100
Message-ID: <20261211150001.71121-1-tiwai@suse.de>
X-Mailer: git-send-email 2.53.1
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
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.999];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-Spam-Flag: NO
X-Spam-Level: 

Although we cover races among several cases, snd_pcm_oss_set_trigger()
and snd_pcm_oss_post() can be still issued during the temporary unlock
of params_lock during read/write, and this can reset oss.period_ptr and
oss.buffer_used unexpectedly.  For covering this race, increment
oss.reset_count appropriately in snd_pcm_oss_set_trigger where
oss.prepare is changed, so that the callers (snd_pcm_oss_read2() and
*_write2()) can check any inconsistency beforehand.

Fixes: 2b094fbc9db6 ("ALSA: pcm: oss: Temporarily unlock during readv/writev calls")
Fixes: 88d55962c727 ("ALSA: pcm: oss: Don't process after reset")
Reported-by: sashiko-bot@kernel.org
Closes: https://lore.kernel.org/sashiko-outbox-257460@kernel.org
Closes: https://lore.kernel.org/sashiko-outbox-257629@kernel.org
Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
v1->v2: drop the reset_count change from snd_pcm_oss_prepare()

 sound/core/oss/pcm_oss.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 906a59b55088..5588d21d6092 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -2114,6 +2114,7 @@ static int snd_pcm_oss_set_trigger(struct snd_pcm_oss_file *pcm_oss_file, int tr
 			runtime->start_threshold = runtime->boundary;
 			cmd = SNDRV_PCM_IOCTL_DROP;
 			runtime->oss.prepare = 1;
+			runtime->oss.reset_count++;
 		}
 
 		err = snd_pcm_kernel_ioctl(psubstream, cmd, NULL);
@@ -2138,6 +2139,7 @@ static int snd_pcm_oss_set_trigger(struct snd_pcm_oss_file *pcm_oss_file, int tr
 			runtime->start_threshold = runtime->boundary;
 			cmd = SNDRV_PCM_IOCTL_DROP;
 			runtime->oss.prepare = 1;
+			runtime->oss.reset_count++;
 		}
 
 		err = snd_pcm_kernel_ioctl(csubstream, cmd, NULL);

base-commit: ad0d75422cd55b023025d1ab30000c152a1848ea
-- 
2.53.1

