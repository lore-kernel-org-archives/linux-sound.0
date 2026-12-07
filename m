Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657161;
	b=5in3hQzjaDcusTGB7aNGf4XINS1QbYO/W/omZm29ajKCtC+vYnYycjq5lJcBCjpky/Ns
	 pF4dbKRiCTwZtquDul7ynu2iAgJFCa8Q0L6K/TPjUBLIcO84LHcNLj1OuJ5unztxBT7as
	 pBTTGZtZtM9nFo9ModuEpTHgIrRAnaDNf7ukZr0Zm5FSLBKAaATjkHuVRxHIVVdM4W5qm
	 7K4R7/Ay3C3afTKpwNQM6r/eeY4qkWZO5T+XRdF0jEs6lxeZPUu0AWzBT4/MtO9PZdZkK
	 ZrNfG84hy82Cyal+DW+El/6hsCF3viKglxS9MsGqLAI6UrsbQ0wu7vHJskXPpSwGf4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657161;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=TTIhZ8CHzej3Ki8lFSez5AXPrKUVeEwoJsU0cYR2I7A=;
	b=YGXj+WRc++T0TPK/gXemsYpJz7RUrvyJy0458RaBTUiXP7GR9NuV2s681dl/1WnT8PC6
	 0GQTToIwPc0IWoTOyFBswt8nF4MOSvNckhMi2D8KXpwQry2blveGwecbjoxL35KsqHd25
	 avOKmV6xOX4OSHOHEy4H3tN1lW0GF+B1T1Ymh8tPm1AaEejipyHHj46uNmxdNuAdv3SYv
	 iAkmY6KMc8SDidsHjBaRUmAEsDAAZKtuaxMg9K2hXqPnhTpPP6Zq0hKDTZMnzdIKJzyIq
	 q51wgZpWj4NNGx9BubrMZEnVRgJunrgmwiEIGOEdyVh8zgRkRXzNTUzLVMA6NhA6y8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=sL7mU7Nq;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=bJFAr+7Q;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=yhplPH6v;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1betcLt9;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 679CA606A693
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 15:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 679CA606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=sL7mU7Nq;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=bJFAr+7Q;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=yhplPH6v;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1betcLt9
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id EAE3E20222;
	Mon,  7 Dec 2026 15:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796657150; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TTIhZ8CHzej3Ki8lFSez5AXPrKUVeEwoJsU0cYR2I7A=;
	b=sL7mU7Nq3VpYwagiVYdyX+Ud+bJ2QRxBISYLhHCsmsef/CgSkEuVQURadCmf6KUzm62WBG
	RDJ+sgmtwwLwDyHqOCk64LEpT6CMiGz8PoGWX3X68tYET7R69RpRy73+XPVxAUp0zpijtF
	vkvwP3Qf9w1epXLw5iYO8mVIksnNNCo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796657150;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TTIhZ8CHzej3Ki8lFSez5AXPrKUVeEwoJsU0cYR2I7A=;
	b=bJFAr+7QuVZz/7a1fdRA9kE6vvMa6f3WBeKXreMhkUla4jsoA16srJ1tLYNuR24G8mndBC
	+4MT3M5aletb9/AQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796657149; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TTIhZ8CHzej3Ki8lFSez5AXPrKUVeEwoJsU0cYR2I7A=;
	b=yhplPH6vF2n+hxiFjHEzaOFE3YuRmpERqH4sVZ29Cf6Z7TMTrKU+RmZqCAEBVNYTk8FPm+
	DGmmcpG/GPTLk/Mg/qxThMJvJDipqa8bLD1D0HwB4BG3iQCBx6tSPpsDqwV7wB7Us5Iw0v
	+6fDc4dth73OJxQg/PJTpqOnrXfAGi0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796657149;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TTIhZ8CHzej3Ki8lFSez5AXPrKUVeEwoJsU0cYR2I7A=;
	b=1betcLt9/VE8pd8Nzm3JjcYjJ8HcXGpoBzFD5yTDefMH3NtnHIS0ZzwpV7/xNJfKVA4v/a
	F6qCP6EKhAx4dKBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 4087413A1D;
	Mon,  7 Dec 2026 15:25:49 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id oaXCNvvPFmstJAAAD6G6ig:T9
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 15:25:49 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v3 08/12] ALSA: pcm: oss: Unlock temporarily around schedule() in snd_pcm_oss_sync1()
Date: Mon,  7 Dec 2026 16:25:36 +0100
Message-ID: <20261207152546.2367344-9-tiwai@suse.de>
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

snd_pcm_oss_sync1() is called with runtime->oss.params_lock, and
keeping this while calling schedule() might lead to a blockage for
other tasks (e.g. dropping the stream concurrently).

Unlock temporarily while scheduling as a workaround.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 2a70c90119f8..707d4ccb94bd 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1689,7 +1689,9 @@ static int snd_pcm_oss_sync1(struct snd_pcm_substream *substream, size_t size)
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

