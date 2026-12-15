Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336224;
	b=WfC9DaS5lbWOt/quFNEQy7BcaNVdo8VzB4b6kOfu4Vumr9fKAcsj1jtzNlDukpwl1koJ
	 auJTFH/dUoBFAZLPPmCWjEF5vBAVIFjsvNOHXy8a/etKUSNQgkDYfyk6DHvPusNqY0XEj
	 nHLL1GYEXvS8MGEjNlG9QGy6Dk7N4bablB5t87fLT15vULbZTfCvcc43m+sZx+vc5PtzH
	 bgQTIK1vw2m5ye78pZ+SgJFNOT4KF2/ix4Ws1NrxQMj+7Fd2VMvSsjES89bYRvRD/V6pU
	 4mBb+H0am60J5Os/0ylU8OpMp4txFw50SWoOl4l0GGNlbHjnVrqBCXfmEFrGKpYpi1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336224;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:
	 X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=YZZ3wO/Ap3fQ1jV+yGHsorRAKnhoQh5s7o94mXtWcWY=;
	b=TZUUOqzfMrt3JIZbNPofnPtxD0DkknnGDrSEUBMRgl74rWs7gEvX6VQhzmhwmsB+9xkF
	 xXwmZeMt5t15idWuiw2oXjkLqtLhfTne6KAzss1ItZcWvlWuZZLiLdOh88Y2UlTQHv8po
	 /I5L4mI1yu47fmKzNpmFxQmNwP+sxSKqY/kXVdgnt4hijpWCiJuXOXVZtigTup6tcH1v+
	 V5eZKm7BedjovWgY5rSvpemi0EMf6/6AtrAPQhMtR7ML/4D5XO+3ZXk5uAiF2Dx+NGkgw
	 8Puv9VM6A5R85nCpUn6gtVIhVtcHv3IHRXO5D5Yxaenrp0al8I06pqXMrAqAKDaO5Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=mEOgv+6s;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=QGjUyAIV;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=mEOgv+6s;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=QGjUyAIV;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F3D8606A31D;
	Tue, 15 Dec 2026 12:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F3D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=mEOgv+6s;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=QGjUyAIV;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=mEOgv+6s;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=QGjUyAIV
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 81BEE22306;
	Tue, 15 Dec 2026 12:03:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797336220; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YZZ3wO/Ap3fQ1jV+yGHsorRAKnhoQh5s7o94mXtWcWY=;
	b=mEOgv+6sV0f2RD9eD4qOlFDEVKjleadzA3+XJ8zGyO8hf/5naoXmKua6yE3sgAaGZZKhlI
	Km08g0LwKNbdRpuiwlV9hFHdx8CaE5NU4k8NdcKBy6/3j5JN8ZFMebnNC5zfpoCt6YVAFD
	vC4rjlRKgJ+4817NuEU0BEhRMC6D4bM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797336220;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YZZ3wO/Ap3fQ1jV+yGHsorRAKnhoQh5s7o94mXtWcWY=;
	b=QGjUyAIVZJ6kqMpqgZ/94UhelrL1qtzUfOKNqSAYkVHZ/4XWuhEyAqYs6leKDpBxVpejuB
	4hZTTmZM4Zg4uOBQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=mEOgv+6s;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=QGjUyAIV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797336220; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YZZ3wO/Ap3fQ1jV+yGHsorRAKnhoQh5s7o94mXtWcWY=;
	b=mEOgv+6sV0f2RD9eD4qOlFDEVKjleadzA3+XJ8zGyO8hf/5naoXmKua6yE3sgAaGZZKhlI
	Km08g0LwKNbdRpuiwlV9hFHdx8CaE5NU4k8NdcKBy6/3j5JN8ZFMebnNC5zfpoCt6YVAFD
	vC4rjlRKgJ+4817NuEU0BEhRMC6D4bM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797336220;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YZZ3wO/Ap3fQ1jV+yGHsorRAKnhoQh5s7o94mXtWcWY=;
	b=QGjUyAIVZJ6kqMpqgZ/94UhelrL1qtzUfOKNqSAYkVHZ/4XWuhEyAqYs6leKDpBxVpejuB
	4hZTTmZM4Zg4uOBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1CDB813408;
	Tue, 15 Dec 2026 12:03:40 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id u5nQAZwsIWuVRgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 15 Dec 2026 12:03:40 +0000
Date: Tue, 15 Dec 2026 13:03:35 +0100
Message-ID: <87zeu63g4o.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: J Sangster <jdsangster24@gmail.com>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Connor McAdams <conmanx360@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] ALSA: hda/ca0132: Report the front headphone jack
In-Reply-To: <20261214112647.1442693-1-jdsangster24@gmail.com>
References: <20261214112647.1442693-1-jdsangster24@gmail.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Rspamd-Queue-Id: 81BEE22306
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_TO(0.00)[gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	ARC_NA(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_CC(0.00)[suse.com,perex.cz,gmail.com,vger.kernel.org];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[6];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Spam-Level: 
X-Spam-Score: -12.51

On Mon, 14 Dec 2026 12:26:45 +0100,
J Sangster wrote:
> 
> Hi Takashi,
> 
> here is v3 as a series, as you asked.  Patch 1 takes block_report out of
> the bitfield, so that clearing it can't undo jack_dirty.  Patch 2 is the
> ca0132 fix from v2.
> 
> The series is compile-tested on for-next, each patch on its own.  The
> ca0132 change was tested on an AE-5 Plus as v2; v3 hasn't been run on the
> card.
> 
> One thing I left alone: jack_detect_update() clears jack_dirty only after
> reading the pin, so an event that comes in between can get lost there,
> too.  That's older and separate from this series.  I can send a patch for
> it if you like.
> 
> v2 -> v3:
> - New patch 1.
> - Patch 2: clear block_report without checking it first, and drop the
>   comment about the shared word, as patch 1 makes both unnecessary.
> - Use the Assisted-by tag.
> 
> v1 -> v2:
> - Add my missing Signed-off-by.
> - Only clear block_report on a jack that has it set.
> - Add the test result.
> 
> v2: https://lore.kernel.org/r/20261213164849.158186-1-jdsangster24@gmail.com
> v1: https://lore.kernel.org/r/20261212183210.3119608-1-jdsangster24@gmail.com
> 
> J Sangster (2):
>   ALSA: hda: Move block_report out of the bitfield in struct
>     hda_jack_tbl
>   ALSA: hda/ca0132: Report the front headphone jack after a plug event

Applied both patches now to for-next branch.

For the remaining issue suggested by Sashiko, please create an
incremental fix.


thanks,

Takashi
