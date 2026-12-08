Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739723;
	b=PO4kwp4+CWyIa0Lu396KctAo6gG+wmr7F1C+2gJyE389kavpNAWuJW1l+VqFIzFf553Y
	 rQGSMi+Hs8RhRFU+YcMA95tMFjCPGHc+NW6ePHQ+41e1A/vnKHwoD4IB6UdhO73lt5ono
	 kahw930kFaLOpfHrxFXB+z+AnuolQysXlykRuNqCccqyByWd0mMO8oiMWcFswIAIMQ/or
	 6p7MlsmdvBEg/i38wtf6w9ad24FAo8IW1CnFwDqkkoTHFNUDXblqP13JJ3EN6ElMx9pIq
	 ormCcT5iLatk1QaDXVLYTQIVyE5ySwZs5GVzn6W/ktU541UOft99fEh7dJScF5S14Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739723;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=UqYh+WyycdJKsIkHGWfnrw/bKJDnicYccQN2Yu4xcK8=;
	b=VOXsyBd6OHX1jolHxD/1fSNzs8kOhGs89BBX4YLGi2wTPAHteUUJhFmSFDjWBga1ejkh
	 NxsSKeTrv4BlETeHCZhJWyiWg/7Kjz+/qLDFXKabSAoTv37M1ogDE1rmaUbsjyy0ZEE7x
	 RTd1hUf70MJrCoS5x0AVFF6Dn3wtJ0/Axl0BgjW/zDEy4LSvRs/w24feToQ7XrjCGYxGs
	 UsehXN1SNbnphPlTi+78M2IwmUvXJlkLDdD4hL3fTfKR09drdSllafg1+Kt/6OviH+UGA
	 x710bJdMGG5nhql7z+JgzFwxynDse9HJmSeJBEG4ps2JI4oJNumhOh/cHA4yCEeW4MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YjwShNS9;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=lN0JR+vz;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YjwShNS9;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=lN0JR+vz;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97550606A32D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 14:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97550606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YjwShNS9;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=lN0JR+vz;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YjwShNS9;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=lN0JR+vz
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id E278D20050;
	Tue,  8 Dec 2026 14:22:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796739720; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UqYh+WyycdJKsIkHGWfnrw/bKJDnicYccQN2Yu4xcK8=;
	b=YjwShNS9NZjIDB0nHmJFngagscQZXZhxbAbL/J8HJS9a7Ar+Q7iBXomgueCbihOAJFl+Ta
	gfc4KFYTOlp7MgDKrDE97x+jCwhphlPO92BKlIlz3cz33OwN+DP6svOomp05gUr/hgH6Kq
	k8etNeS+x2gxH6J1C/vSqnyZLU0hzT8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796739720;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UqYh+WyycdJKsIkHGWfnrw/bKJDnicYccQN2Yu4xcK8=;
	b=lN0JR+vz2sDRYLqMBbFPgtwmddlzcYtr8b2dzxatXByhjShvlJMvoJyX3ggAiXpjw/zOB6
	Uc+cwpbWuLggf4BQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796739720; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UqYh+WyycdJKsIkHGWfnrw/bKJDnicYccQN2Yu4xcK8=;
	b=YjwShNS9NZjIDB0nHmJFngagscQZXZhxbAbL/J8HJS9a7Ar+Q7iBXomgueCbihOAJFl+Ta
	gfc4KFYTOlp7MgDKrDE97x+jCwhphlPO92BKlIlz3cz33OwN+DP6svOomp05gUr/hgH6Kq
	k8etNeS+x2gxH6J1C/vSqnyZLU0hzT8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796739720;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UqYh+WyycdJKsIkHGWfnrw/bKJDnicYccQN2Yu4xcK8=;
	b=lN0JR+vz2sDRYLqMBbFPgtwmddlzcYtr8b2dzxatXByhjShvlJMvoJyX3ggAiXpjw/zOB6
	Uc+cwpbWuLggf4BQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B285B139E2;
	Tue,  8 Dec 2026 14:22:00 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id x1cSFIgSGGsHHQAAD6G6ig:T5
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 14:22:00 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v5 04/11] ALSA: pcm: oss: Don't process after reset
Date: Tue,  8 Dec 2026 15:21:45 +0100
Message-ID: <20261208142155.2730929-5-tiwai@suse.de>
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
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.995];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Flag: NO

snd_pcm_oss_reset() can be issued in the middle of read or write, and
it can reset the buffer offset.  Meanwhile, a blocked read/write can
return after that, and it still tries to proceed without knowing the
reset offset, which can result in a bogus buffer position.

Add sanity checks at the end of snd_pcm_oss_write2() and *_read2(),
so that it can see whether the stream has been reset or synced.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index bee5bc03349a..d5ed01538995 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1397,6 +1397,9 @@ static ssize_t snd_pcm_oss_write2(struct snd_pcm_substream *substream, const cha
 			return frames1;
 		bytes = frames_to_bytes(runtime, frames1);
 	}
+
+	if (runtime->oss.params || runtime->oss.prepare)
+		return 0; /* it's been reset */
 	return bytes;
 }
 
@@ -1505,6 +1508,9 @@ static ssize_t snd_pcm_oss_read2(struct snd_pcm_substream *substream, char *buf,
 			return frames1;
 		bytes = frames_to_bytes(runtime, frames1);
 	}
+
+	if (runtime->oss.params || runtime->oss.prepare)
+		return 0; /* it's been reset */
 	return bytes;
 }
 
-- 
2.53.0

