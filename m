Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657155;
	b=Kmxl/egsZ3mTZ6yI0I8WincftiO6F/fBzE+wB7E8cqKbVKeJg41c3cVmcpyXYj7rf1mx
	 6Pj1asHfKnjqnqOLBADq605OIQhV3EL4f1m3tcayS+kHJnyEBw0tY8ZL8/k61fWS+GFnI
	 PC6igC8Og65h486mRJ3BF4CMnzcSa0lydmWQiGsZjeHspyCYCqEkXI55Z2MtPC5kbzugC
	 6RX/BajUhdFhAll3yzHOzPVpyDz5+bDle8Mv89nq5cneYXwgQc1894m3JUHi8aVyCPCZU
	 +ynkCI1CNtVbVPR1WQQUvhCiAKXqS1kXE0h6ZjvS5Y729hbvFNQCEgboZkjKp0qfy8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657155;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=8KXQqSJPzq9FYMY2CZlEsmZspaMiPy+zWRjMODjqt2o=;
	b=SJNSIyLPkzgIpqa5WKoVN1c5Y/JKxQqepA5I2Qm9kfKUb2FXT6jbxTt7bXxL0U2g9etz
	 rdaF+sKMRtQPe+8VlAom+/fgxlGyN/9iD2FNgEt8bwkc02C3FQtEktB15pv6UjFEp1ais
	 tClAEF/7fcgRYgfvnzI3CfPEHlhyP5YpHSvu9zXcu36lXsH37FKdmTSmqm+oh4e+RTdbN
	 VcXr2zgK/mNixy5HmqcMhveiy3oOpp18VzIFCFMShdgf+e4V8NIn5vgYgjHSv6ZI+A0PB
	 hYZZq9fMqVqfAOheAob0l0KCAkUbE+6rqlMgrNxfLYqSNowr2bcbC0CP2frArtm17Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=uhMTYqTK;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=z5qJZ7MI;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=uhMTYqTK;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=z5qJZ7MI;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D656606A6A1
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 15:25:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D656606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=uhMTYqTK;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=z5qJZ7MI;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=uhMTYqTK;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=z5qJZ7MI
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 52C583F400;
	Mon,  7 Dec 2026 15:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796657150; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8KXQqSJPzq9FYMY2CZlEsmZspaMiPy+zWRjMODjqt2o=;
	b=uhMTYqTKfE8t9uo3KHgL0wBppJyydFR751jUrOl92hIbGPkXFe5CS8cRpg90VXmXzvyz9o
	13UWSBJ9tFQy6IHf6ie6uBFB7mWZThZMS1MlzIkpPs0uXn5sXlk4WILgPdI1cMGq+8ZnY5
	QpyIRJ32Hv/ge6GbtxoA52xLN97tX3Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796657150;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8KXQqSJPzq9FYMY2CZlEsmZspaMiPy+zWRjMODjqt2o=;
	b=z5qJZ7MIxB8ryjX75hW84yrGkdCklzO7lE0Fj8H/m0ckxud+uoGhNUaXaxrqyqszzPDoGN
	Hm1MWCYi/s3RYwBQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796657150; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8KXQqSJPzq9FYMY2CZlEsmZspaMiPy+zWRjMODjqt2o=;
	b=uhMTYqTKfE8t9uo3KHgL0wBppJyydFR751jUrOl92hIbGPkXFe5CS8cRpg90VXmXzvyz9o
	13UWSBJ9tFQy6IHf6ie6uBFB7mWZThZMS1MlzIkpPs0uXn5sXlk4WILgPdI1cMGq+8ZnY5
	QpyIRJ32Hv/ge6GbtxoA52xLN97tX3Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796657150;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8KXQqSJPzq9FYMY2CZlEsmZspaMiPy+zWRjMODjqt2o=;
	b=z5qJZ7MIxB8ryjX75hW84yrGkdCklzO7lE0Fj8H/m0ckxud+uoGhNUaXaxrqyqszzPDoGN
	Hm1MWCYi/s3RYwBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9EDE013A29;
	Mon,  7 Dec 2026 15:25:49 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id oaXCNvvPFmstJAAAD6G6ig:T12
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 15:25:49 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v3 11/12] ALSA: pcm: oss: Take buffer access lock before temporary unlocks
Date: Mon,  7 Dec 2026 16:25:39 +0100
Message-ID: <20261207152546.2367344-12-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207152546.2367344-1-tiwai@suse.de>
References: <20261207152546.2367344-1-tiwai@suse.de>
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
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email];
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

Just like ALSA-native API calls, get the buffer access lock properly
before calling the __snd_pcm_lib_xfer(), so that the further hw_params
and co can be prevented.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 74babd3bb71e..44aab7387c7e 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -29,6 +29,7 @@
 #include <linux/soundcard.h>
 #include <sound/initval.h>
 #include <sound/mixer_oss.h>
+#include "../pcm_local.h"
 
 #define OSS_ALSAEMULVER		_SIOR ('M', 249, int)
 
@@ -1214,10 +1215,14 @@ snd_pcm_sframes_t snd_pcm_oss_write3(struct snd_pcm_substream *substream, const
 			if (ret < 0)
 				break;
 		}
+		ret = snd_pcm_buffer_access_get(runtime);
+		if (ret < 0)
+			break;
 		mutex_unlock(&runtime->oss.params_lock);
 		ret = __snd_pcm_lib_xfer(substream, (void *)ptr, true,
 					 frames, in_kernel);
 		mutex_lock(&runtime->oss.params_lock);
+		snd_pcm_buffer_access_put(runtime);
 		if (ret != -EPIPE && ret != -ESTRPIPE)
 			break;
 		/* test, if we can't store new data, because the stream */
@@ -1253,12 +1258,16 @@ snd_pcm_sframes_t snd_pcm_oss_read3(struct snd_pcm_substream *substream, char *p
 				break;
 		}
 		ret = snd_pcm_oss_capture_position_fixup(substream, &delay);
+		if (ret < 0)
+			break;
+		ret = snd_pcm_buffer_access_get(runtime);
 		if (ret < 0)
 			break;
 		mutex_unlock(&runtime->oss.params_lock);
 		ret = __snd_pcm_lib_xfer(substream, (void *)ptr, true,
 					 frames, in_kernel);
 		mutex_lock(&runtime->oss.params_lock);
+		snd_pcm_buffer_access_put(runtime);
 		if (ret == -EPIPE) {
 			if (snd_pcm_get_state(substream) == SNDRV_PCM_STATE_DRAINING) {
 				ret = snd_pcm_kernel_ioctl(substream, SNDRV_PCM_IOCTL_DROP, NULL);
@@ -1293,9 +1302,13 @@ snd_pcm_sframes_t snd_pcm_oss_writev3(struct snd_pcm_substream *substream, void
 			if (ret < 0)
 				break;
 		}
+		ret = snd_pcm_buffer_access_get(runtime);
+		if (ret < 0)
+			break;
 		mutex_unlock(&runtime->oss.params_lock);
 		ret = snd_pcm_kernel_writev(substream, bufs, frames);
 		mutex_lock(&runtime->oss.params_lock);
+		snd_pcm_buffer_access_put(runtime);
 		if (ret != -EPIPE && ret != -ESTRPIPE)
 			break;
 
@@ -1330,9 +1343,13 @@ snd_pcm_sframes_t snd_pcm_oss_readv3(struct snd_pcm_substream *substream, void *
 			if (ret < 0)
 				break;
 		}
+		ret = snd_pcm_buffer_access_get(runtime);
+		if (ret < 0)
+			break;
 		mutex_unlock(&runtime->oss.params_lock);
 		ret = snd_pcm_kernel_readv(substream, bufs, frames);
 		mutex_lock(&runtime->oss.params_lock);
+		snd_pcm_buffer_access_put(runtime);
 		if (ret != -EPIPE && ret != -ESTRPIPE)
 			break;
 	}
-- 
2.53.0

