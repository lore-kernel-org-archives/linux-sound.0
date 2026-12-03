Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297705;
	b=VVH33jkmzEyPxcaD70ExyVI4tWq/bunjXm9BFVDJOEsOArVByjMSWLM/9se+iKVI8tv5
	 fLsG9EB88qmmq8e+QzKXhNnmW9Kb6GUiNA84+smBduobgzoKVXsnPR9/zXFVhlRQha5ZL
	 EU73rKO4iqDJc+h/jIlI2npVCW1LLP1V+b1xhY3s4L/OMmNBT250zyC/A6M8YtN7J7UM2
	 Co5LzWtVSr6/4Jm67GkFF2OSN5itOgGT8LZFLn5+aYureXKU0C9VrRJUAKVwZn0SZXXY2
	 eXxHgT5n9FuQ0O240cVl0yGO55jj+7UCWrtrmTMjEoFaXI120Wg3/9xm/SzEBeZzTvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297705;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spamd-Result:X-Spam-Score;
	bh=nuRbn8rRCmYkqhGCoYbs8Oux/mGanCYWQSS/3E4WX0I=;
	b=GFZ7uFeegV3uWrFa2/ipfB6aJMZe8m8eIlhW7HXmdeSgNSiwZik8kimXd80vye+8F7zi
	 OAcsv7Wi4ZJiHuvNIOYBTVknIb4tj3oW5f1KQwItD3fcYJfWhq9qf1YH0eVoEJcmJk/JC
	 jRQHb56cJtbIDx5bGHoPAyTGhQxhcBXgsNPAp21+5XXdImNhPspCxZYcMI+MJt8EA3e8x
	 90vT541O9qefiQJsIbX44ymDwMLZfqm703ps6R+4r2/b9LbPGsLtmlBjF/ngM0dCLN5+G
	 bTb5MT76O52iJyAl2yMZQs/hALcAZ3FGf+TAIjBe4lH6k3e7SU1zGVLNMI3WHcu3R5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=hRnVIVLX;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=T4cm5SVl;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=hRnVIVLX;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=T4cm5SVl;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1983A606A322
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 11:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1983A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=hRnVIVLX;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=T4cm5SVl;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=hRnVIVLX;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=T4cm5SVl
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 4496934FC5;
	Thu,  3 Dec 2026 11:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796297703; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=nuRbn8rRCmYkqhGCoYbs8Oux/mGanCYWQSS/3E4WX0I=;
	b=hRnVIVLXQB4BNHOphpBbcdbxGxqevVEydBkdgXa4TsAoKdPyK+P/f9RALiGHdtjcpAWKRz
	KrDv69CcuPWcTPBIAYSeQlhtAXdsbp3V8w0QwQmm8W0RvVeEOIkKki8n2WXm98INz7P1Am
	amuwF//sxq7pg0eVs08A9rVaXSbPIF4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796297703;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=nuRbn8rRCmYkqhGCoYbs8Oux/mGanCYWQSS/3E4WX0I=;
	b=T4cm5SVlB9HAOOpwRys82AyWBXJzY6ktalKaRrKK6eMf6BrQN/2YksuC+ODCufWlY1mFfz
	LyzxEnTF/Vum9DAg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=hRnVIVLX;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=T4cm5SVl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796297703; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=nuRbn8rRCmYkqhGCoYbs8Oux/mGanCYWQSS/3E4WX0I=;
	b=hRnVIVLXQB4BNHOphpBbcdbxGxqevVEydBkdgXa4TsAoKdPyK+P/f9RALiGHdtjcpAWKRz
	KrDv69CcuPWcTPBIAYSeQlhtAXdsbp3V8w0QwQmm8W0RvVeEOIkKki8n2WXm98INz7P1Am
	amuwF//sxq7pg0eVs08A9rVaXSbPIF4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796297703;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=nuRbn8rRCmYkqhGCoYbs8Oux/mGanCYWQSS/3E4WX0I=;
	b=T4cm5SVlB9HAOOpwRys82AyWBXJzY6ktalKaRrKK6eMf6BrQN/2YksuC+ODCufWlY1mFfz
	LyzxEnTF/Vum9DAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0D7291348F;
	Thu,  3 Dec 2026 11:35:03 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id DLmMNeZTEWuXZQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 03 Dec 2026 11:35:03 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: pcm: Prohibit linking from/to OSS substream
Date: Thu,  3 Dec 2026 12:34:59 +0100
Message-ID: <20261203113501.1222374-1-tiwai@suse.de>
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
X-Rspamd-Queue-Id: 4496934FC5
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
	TO_DN_NONE(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim,suse.de:email];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.01

The linked PCM is provided only for ALSA-native substreams.  Since OSS
emulation layer has exceptions and complications, we should avoid
mixing with OSS substream.  For more safety, add a sanity check to
snd_pcm_link() and prune the OSS substreams.

Cc: <stable@vger.kernel.org>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/pcm_native.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 4b410061883a..50239b769600 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -2435,6 +2435,8 @@ static int snd_pcm_link(struct snd_pcm_substream *substream, int fd)
 	    substream->runtime->state != substream1->runtime->state ||
 	    substream->pcm->nonatomic != substream1->pcm->nonatomic)
 		return -EBADFD;
+	if (is_oss_stream(substream) || is_oss_stream(substream1))
+		return -EBADFD;
 	if (snd_pcm_stream_linked(substream1))
 		return -EALREADY;
 
-- 
2.53.0

