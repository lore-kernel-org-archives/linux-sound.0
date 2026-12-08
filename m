Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739723;
	b=YWpJg/nk1UZKJORvyBdEh5ugHZfDm+3n3oV1Gha6+A2lELYpkfZkh6cOq0OWwn4R+d8k
	 A8b9TpgJaWSiBNZScGRoJJOihUzE9erLxQYe/V9OIv2Kv3zWniVOshNvAU2GzIBZRF2fI
	 aAVIUGhiBIXCveNQfjw9B4kpo7P1mjw4ky1prC6HTpwpJ+A5LtPvVTHwGKaIHHQTcR3FY
	 xTzZRd+muKmqvP5bq75UlSIrE0eR9pmWlOh2P6Nph5XmVSb8jYMFf3sjOvNMR1tnVzoUl
	 byg2pr/s9FUbzFoOpxgYUCel5GXtYhvcQSYmuZ3HxStTePzlsjGuKUuBRpLAC4VCjHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739723;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=NJsGBqoVKawtiGQfCdaGzhDJ48B7Kn25mglyBBvJnOE=;
	b=fY+WirZ7UDRDdq2yyXYZrA2CTlaycYIrQGhkyDr/8mXIM3Jvm5BArUDRDIc9FurP1qAT
	 6/OysyvYASBqaStPi7W9MD3ZL58j5BAeHvYSuPhJisDZBtgql1/IFL3VLhlnAiiOwyr83
	 WMuRF5KjJi9PkuKEYViCKkzVLMC8gB8T9rn3RyWCMcYSPZbuaNb45lHvnE9yUYnzC/nTY
	 MDiGPY1E2C8Js+U293NYpPBvyvYGj9+AKtsySYUzH+3To2z0SeCg0P3KUO4tE9+B8f2QL
	 K3MII75bbWS5RLv1XsHDE1p7J0BIaaSlSvDyQyXBfSyZC6ieQQNlIsItvnqX0BuxdyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=B78EBuUb;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2KrArfr4;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=B78EBuUb;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2KrArfr4;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1040606A333
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 14:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1040606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=B78EBuUb;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2KrArfr4;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=B78EBuUb;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2KrArfr4
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 24AD720053;
	Tue,  8 Dec 2026 14:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796739721; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NJsGBqoVKawtiGQfCdaGzhDJ48B7Kn25mglyBBvJnOE=;
	b=B78EBuUbeYkgQs5ex/9NtdKFzgIeJ7ipeB4c0UHUQC2bMlXg8reAc9o6wtnRnuVxsFgAQO
	bgU7OrVHlGTeZG7rsj37qxV3zhpyRVD8DyJv5d/Tnw0VKbxawkLmP6Qc5suaLE2d/zzovD
	/GvszQqxm9SC+NFlLt5I1WfB8KCYEJM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796739721;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NJsGBqoVKawtiGQfCdaGzhDJ48B7Kn25mglyBBvJnOE=;
	b=2KrArfr4KmPdQrxn6aiekrnyzJouBm1uTJFItLL+JR4FKsX2TAO5O8MByUlSefyRH3bB18
	W5z0nS6rgDHwmeBw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=B78EBuUb;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=2KrArfr4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796739721; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NJsGBqoVKawtiGQfCdaGzhDJ48B7Kn25mglyBBvJnOE=;
	b=B78EBuUbeYkgQs5ex/9NtdKFzgIeJ7ipeB4c0UHUQC2bMlXg8reAc9o6wtnRnuVxsFgAQO
	bgU7OrVHlGTeZG7rsj37qxV3zhpyRVD8DyJv5d/Tnw0VKbxawkLmP6Qc5suaLE2d/zzovD
	/GvszQqxm9SC+NFlLt5I1WfB8KCYEJM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796739721;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NJsGBqoVKawtiGQfCdaGzhDJ48B7Kn25mglyBBvJnOE=;
	b=2KrArfr4KmPdQrxn6aiekrnyzJouBm1uTJFItLL+JR4FKsX2TAO5O8MByUlSefyRH3bB18
	W5z0nS6rgDHwmeBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id F099A139DE;
	Tue,  8 Dec 2026 14:22:00 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id x1cSFIgSGGsHHQAAD6G6ig:T9
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 14:22:00 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v5 08/11] ALSA: pcm: oss: Unlock temporarily around schedule() in snd_pcm_oss_sync1()
Date: Tue,  8 Dec 2026 15:21:49 +0100
Message-ID: <20261208142155.2730929-9-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208142155.2730929-1-tiwai@suse.de>
References: <20261208142155.2730929-1-tiwai@suse.de>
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
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_DN_NONE(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	FROM_EQ_ENVFROM(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:email,suse.de:dkim];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCVD_TLS_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 24AD720053

snd_pcm_oss_sync1() is called with runtime->oss.params_lock, and
keeping this while calling schedule() might lead to a blockage for
other tasks (e.g. dropping the stream concurrently).

Unlock temporarily while scheduling as a workaround.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 2186fdd9c59a..7179daadf5b4 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1647,7 +1647,9 @@ static int snd_pcm_oss_sync1(struct snd_pcm_substream *substream, size_t size)
 			set_current_state(TASK_RUNNING);
 			break;
 		}
+		mutex_unlock(&runtime->oss.params_lock);
 		res = schedule_timeout(10 * HZ);
+		mutex_lock(&runtime->oss.params_lock);
 		if (signal_pending(current)) {
 			result = -ERESTARTSYS;
 			break;
-- 
2.53.0

