Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758589;
	b=icOmpJzsuenQakRnu6sKC1Uld9N3Tjs5B2VgazsC2GcsB0zya6ldXkMFxEvZNDETD1Xl
	 CINeKxh2p7IKaa47oxRIUilGakU/zmHUuPvtPYBhUYmuMABDpAx7Ky2O17tV92FWnCH6D
	 9l6dMoq0Iv8Kr9WIhFzrqGpe83zRZQM0vLGgbOewqge7WyzAGcDj3smjTCAicZ6d9cA4m
	 asJDWnb0UynvRLRq2kyVCZzs0F6J/IpeEgSj+5t2+E/cU0IN6Zw6jEKFj2b9Tvs7kOTMy
	 QtvxzgvP9AwKvaPx60DT7sJWR1h8mK8yaVzQAugqKBGyR8VaT2JLUvLhWEZavNpbUNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758589;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=vZ9G2tNHB3I/Tgg7eQsTna7lkzHoxGQp3sQV04xN2Mk=;
	b=qAQH+7EYcPU5n6RlxOxhmkK1QHOin+a5xkU+Co4fLAVmaZ5kFk2Xx+rZz2MxYg+DsH0x
	 L3NjyWK0P/7CXXuHC1Rky7J0EXOp6hmHP07ECKIaInAnTbPpzRWyaOVCP04+RzkffRihC
	 mQFV6cNqln2QVOSP4RRA1OyY/kIUHUIqAyAmypNkmlBPIbJDyCKvVwgxDaS2Mvo8QzDr9
	 CUBs7EKp4vX5+23ojQNoHeK8Vd5D4hZq0s7G+/DoAGz/+XNLi4DdEiaMOmagcuHSfj+UL
	 Re7mHe+QHf88QVFGyHYoiEuFoMTO1Xr5wijN7OiGAlQt2Q7jGRlpJ8pu0lOJ0u12fWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VnZef1+K;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="FKrGg/Iq";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VnZef1+K;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="FKrGg/Iq";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB54606A338
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 19:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DB54606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VnZef1+K;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FKrGg/Iq;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VnZef1+K;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FKrGg/Iq
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id CAF391FCCC;
	Tue,  8 Dec 2026 19:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758586; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vZ9G2tNHB3I/Tgg7eQsTna7lkzHoxGQp3sQV04xN2Mk=;
	b=VnZef1+KI1/RALtkIS16L3FWsNTkj4F64TmCgneq5RCy24VBdU2XDydydvJ0+5wfs2PKW9
	ugfFR+k4ojxCc4H3rpmgLjOXX4ae7aWT3/Ip13co4D9UGL9IkLU0B6gimK+/IyDzEk0Jt9
	BnaQpbNEey8IwdbYM/I2ga1aHPQapQo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758586;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vZ9G2tNHB3I/Tgg7eQsTna7lkzHoxGQp3sQV04xN2Mk=;
	b=FKrGg/IqEdtD9BwL28ycpBbMSJWYDYIKZyfmstp3UsvEhLuzmYR4ZgGiWOYn+C+HDGwCFf
	8ERX1WkyLx1C96Bw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=VnZef1+K;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="FKrGg/Iq"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758586; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vZ9G2tNHB3I/Tgg7eQsTna7lkzHoxGQp3sQV04xN2Mk=;
	b=VnZef1+KI1/RALtkIS16L3FWsNTkj4F64TmCgneq5RCy24VBdU2XDydydvJ0+5wfs2PKW9
	ugfFR+k4ojxCc4H3rpmgLjOXX4ae7aWT3/Ip13co4D9UGL9IkLU0B6gimK+/IyDzEk0Jt9
	BnaQpbNEey8IwdbYM/I2ga1aHPQapQo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758586;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vZ9G2tNHB3I/Tgg7eQsTna7lkzHoxGQp3sQV04xN2Mk=;
	b=FKrGg/IqEdtD9BwL28ycpBbMSJWYDYIKZyfmstp3UsvEhLuzmYR4ZgGiWOYn+C+HDGwCFf
	8ERX1WkyLx1C96Bw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2784413A20;
	Tue,  8 Dec 2026 19:36:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id o38MNThcGGsSYgAAD6G6ig:T9
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 19:36:26 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v5 08/12] ALSA: pcm: oss: Unlock temporarily around schedule() in snd_pcm_oss_sync1()
Date: Tue,  8 Dec 2026 20:36:17 +0100
Message-ID: <20261208193623.58899-9-tiwai@suse.de>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208193623.58899-1-tiwai@suse.de>
References: <20261208193623.58899-1-tiwai@suse.de>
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
X-Rspamd-Queue-Id: CAF391FCCC
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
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
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCPT_COUNT_ONE(0.00)[1];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_TRACE(0.00)[suse.de:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.01

snd_pcm_oss_sync1() is called with runtime->oss.params_lock, and
keeping this while calling schedule() might lead to a blockage for
other tasks (e.g. dropping the stream concurrently).

Unlock temporarily while scheduling as a workaround.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 2f476e3f771d..10db15879311 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1648,7 +1648,9 @@ static int snd_pcm_oss_sync1(struct snd_pcm_substream *substream, size_t size)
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
2.53.1

