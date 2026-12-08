Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758589;
	b=0qVTXsVHNk2oig7OKLQlIUOwqFYdnJ1GnoN4GdaQxgF9ElvEGxZ0LWeM0CEVunjhCEln
	 N5KkaWF6grSYffJYQfOWbi7suyWN+YXJxaDdbMELeCwd0o5NjG/fBCYCv3DsTUF6w8BGH
	 9KkWba4AGxcyCBF4IeF/svktI5xCNK5z+EqVIiACYUzhbcLiHXfPSoKQgizfC1BkBNIJM
	 Tnmzt1cJIp/ys5IPvbJHmgaxFmFyUvko+TYHMzuJFPWHC3ylEDW3fgqn1sE5dtkojZvnx
	 9F7Td7WOYIRVGNCz+RfuhK/T7nML2u9878VqgwlGSsRFNMja9kz5D7K9erZRqDtlk5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758589;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=jv/f6V9JQZJ+2XZOUqMLcaAPqa8hlCTnPrRCi96eMuQ=;
	b=YJeOHxgk91PZoRTS48n5D259AumahKWAMVxV/Pzv+V1O05P63aeJXOY7S1nucpvE/9We
	 206OPOY9rVgNdqXOfXjtGcKCbNrp0yilHcGobQVD67H2hYYL5u+b4V7lJhRyyiz1lmhdQ
	 eTOahQtqkXGO4QaKcbairS+iUmkq0I5b36g51Mf2fXDeS/U9CT/4ZwsLkCNdgLmqvuGzZ
	 dxxmmUbPq6e+CeH4fLg25entPzVvnb01zlQ2PBrm1IkKYDlum0nGtjGs/xIeR5lzAwrpx
	 sl8qYQsCKTcg3gXBvLPAUhVsxQhlbdjQeKqQwcsn5bN+L4kxdDQrjnqzpmMSjB4KDkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=DCxgCqxZ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XZmvp+LY;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=DCxgCqxZ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XZmvp+LY;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC87606A32F
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 19:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EC87606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=DCxgCqxZ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XZmvp+LY;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=DCxgCqxZ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XZmvp+LY
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 07D971FE56;
	Tue,  8 Dec 2026 19:36:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758587; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jv/f6V9JQZJ+2XZOUqMLcaAPqa8hlCTnPrRCi96eMuQ=;
	b=DCxgCqxZsTtid/dpop0cEzqd3yLcyUuPzTV7s99QnGTd9aEUXHTlhkkxcFa2S4/sdNttxH
	ljlcJzYkZbnMHpxubUEckrIxEc+/SLD7Ns2f2obNahcXXuK/lcrzwgw+jIg7yljVZpSIrR
	wfGdp4yPX5mzvZG26XSnbqeS7FikQik=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758587;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jv/f6V9JQZJ+2XZOUqMLcaAPqa8hlCTnPrRCi96eMuQ=;
	b=XZmvp+LYfO2Bb1wiFd6u4Uff4nnmNs/cpdgrQ1lv/OZkBiPVYMTcKL2oxnzKQb890zX5Sl
	K98YKmuRMAOawjBQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758587; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jv/f6V9JQZJ+2XZOUqMLcaAPqa8hlCTnPrRCi96eMuQ=;
	b=DCxgCqxZsTtid/dpop0cEzqd3yLcyUuPzTV7s99QnGTd9aEUXHTlhkkxcFa2S4/sdNttxH
	ljlcJzYkZbnMHpxubUEckrIxEc+/SLD7Ns2f2obNahcXXuK/lcrzwgw+jIg7yljVZpSIrR
	wfGdp4yPX5mzvZG26XSnbqeS7FikQik=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758587;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jv/f6V9JQZJ+2XZOUqMLcaAPqa8hlCTnPrRCi96eMuQ=;
	b=XZmvp+LYfO2Bb1wiFd6u4Uff4nnmNs/cpdgrQ1lv/OZkBiPVYMTcKL2oxnzKQb890zX5Sl
	K98YKmuRMAOawjBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 8AC0413A29;
	Tue,  8 Dec 2026 19:36:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id o38MNThcGGsSYgAAD6G6ig:T12
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 19:36:26 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v5 11/12] ALSA: pcm: oss: Temporarily unlock during readv/writev calls
Date: Tue,  8 Dec 2026 20:36:20 +0100
Message-ID: <20261208193623.58899-12-tiwai@suse.de>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email];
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

snd_pcm_oss_readv3() and *_writev3() invoke snd_pcm_kernel_readv() and
*_writev() functions, respectively, but they don't do unlock
oss.params_lock unlike snd_pcm_oss_read3() and *_write3().  This might
lead to potential deadlocks.

Do unlock temporarily around the calls of snd_pcm_kernel_readv() and
*_writev().

Fixes: e3a5d59a17e9 ("[ALSA] Fix races in PCM OSS emulation")
Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index fafff5ef489a..9814a5bc45ab 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1273,6 +1273,7 @@ snd_pcm_sframes_t snd_pcm_oss_read3(struct snd_pcm_substream *substream, char *p
 #ifdef CONFIG_SND_PCM_OSS_PLUGINS
 snd_pcm_sframes_t snd_pcm_oss_writev3(struct snd_pcm_substream *substream, void **bufs, snd_pcm_uframes_t frames)
 {
+	struct snd_pcm_runtime *runtime = substream->runtime;
 	snd_pcm_state_t state;
 	int ret;
 	while (1) {
@@ -1289,7 +1290,9 @@ snd_pcm_sframes_t snd_pcm_oss_writev3(struct snd_pcm_substream *substream, void
 			if (ret < 0)
 				break;
 		}
+		mutex_unlock(&runtime->oss.params_lock);
 		ret = snd_pcm_kernel_writev(substream, bufs, frames);
+		mutex_lock(&runtime->oss.params_lock);
 		if (ret != -EPIPE && ret != -ESTRPIPE)
 			break;
 
@@ -1303,6 +1306,7 @@ snd_pcm_sframes_t snd_pcm_oss_writev3(struct snd_pcm_substream *substream, void
 	
 snd_pcm_sframes_t snd_pcm_oss_readv3(struct snd_pcm_substream *substream, void **bufs, snd_pcm_uframes_t frames)
 {
+	struct snd_pcm_runtime *runtime = substream->runtime;
 	snd_pcm_state_t state;
 	int ret;
 	while (1) {
@@ -1323,7 +1327,9 @@ snd_pcm_sframes_t snd_pcm_oss_readv3(struct snd_pcm_substream *substream, void *
 			if (ret < 0)
 				break;
 		}
+		mutex_unlock(&runtime->oss.params_lock);
 		ret = snd_pcm_kernel_readv(substream, bufs, frames);
+		mutex_lock(&runtime->oss.params_lock);
 		if (ret != -EPIPE && ret != -ESTRPIPE)
 			break;
 	}
-- 
2.53.1

