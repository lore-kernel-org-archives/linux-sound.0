Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336472;
	b=48repzmkNVjJOfRW4ViNw5DgNG7UsCBq8dDK/UCgwRu8ynUOomSnOUlmN/45OKft8y67
	 WlhNIgHJy8WRpUPfYNGcd6guqYfk0HQdN3Lg4reTAvCer4S6K+VJUcvbZUDMHZR18i7J3
	 I0IFx88UOjzyXAry/mF4OCX1Lamqz8pkc26GCQ/1STfjED1cGNTaCqU5F0lXweO7Ck1da
	 UH2PqZNeNFnTVCHdJ4vMv/GUTstpv+3+NlRf/eJ3VedX2m7TPJQ1T9w9d/fix5FmLLiWU
	 W6uP1IdSMy6WJOruv0NIZgnGJIb8mqLMu0Yah0m6Si/CKrBpwgl+ZuXzNNUZ7NUGx2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336472;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:
	 X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=JJtYC/DNoflFz+/oEMgrjf6xU9og9LxWW51vjbx5LoQ=;
	b=ZIRblx1yM6JMpmnHHluiHa2HD/Xiu/fLzexndjwA2GMKNo52wc6UFhZccKWrQUJTzUPW
	 8sajpKPydhX6hIb0AaTZzGh1b7Kt+VNvU7VLLyyWLeSCo3oUD+c7GUCiX8GOFO2kyKn7F
	 PNLH2s76yZytl+Ub/WphOiV3RmxlGDl6Da0SUeHt+iR6TvKQY9oz3NT/n9LkzfQt4uS7g
	 fsR92BgOwt+nJpKqlGNiN1oQUMWIVEdkM1k2EMOaSMGiKFknD93hxhducu5zklOcuzYoU
	 s18cgxUnPXTy99Ik6xBTRevoFwFHQWSI+1FXpR827oDLSb9SXPtR9pFROG8KDwwwHqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="oMsJf8/E";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Mlvr7nXS;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="oMsJf8/E";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Mlvr7nXS;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA83606A321;
	Tue, 15 Dec 2026 12:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EA83606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=oMsJf8/E;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Mlvr7nXS;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=oMsJf8/E;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Mlvr7nXS
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 2DA151F385;
	Tue, 15 Dec 2026 12:07:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797336469; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JJtYC/DNoflFz+/oEMgrjf6xU9og9LxWW51vjbx5LoQ=;
	b=oMsJf8/EJ/+YWI8Tpl+UuxnxPZVhIsixudWGxIOc9VNqweEb5uRiQSgbGIqqmkpR+VpdKl
	fdq56VJelwBz2yy8/38cVaS+I/NByVvipK1TQpweGhFa4v6nWbPgUChVLkcQlk171quFNc
	zQk/bHOaV/nLQreuLC6x+3E+HwZkwfQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797336469;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JJtYC/DNoflFz+/oEMgrjf6xU9og9LxWW51vjbx5LoQ=;
	b=Mlvr7nXSFea2kpcrHU1YV/kp5l9jI09ZwtfrwuUOfkQHtZalSfnQaE/soFV4VvPOkrPx2c
	3YlzJgVtK8BwXIBQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b="oMsJf8/E";
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=Mlvr7nXS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797336469; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JJtYC/DNoflFz+/oEMgrjf6xU9og9LxWW51vjbx5LoQ=;
	b=oMsJf8/EJ/+YWI8Tpl+UuxnxPZVhIsixudWGxIOc9VNqweEb5uRiQSgbGIqqmkpR+VpdKl
	fdq56VJelwBz2yy8/38cVaS+I/NByVvipK1TQpweGhFa4v6nWbPgUChVLkcQlk171quFNc
	zQk/bHOaV/nLQreuLC6x+3E+HwZkwfQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797336469;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JJtYC/DNoflFz+/oEMgrjf6xU9og9LxWW51vjbx5LoQ=;
	b=Mlvr7nXSFea2kpcrHU1YV/kp5l9jI09ZwtfrwuUOfkQHtZalSfnQaE/soFV4VvPOkrPx2c
	3YlzJgVtK8BwXIBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E84EF13408;
	Tue, 15 Dec 2026 12:07:48 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id /vePNZQtIWskSwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 15 Dec 2026 12:07:48 +0000
Date: Tue, 15 Dec 2026 13:07:48 +0100
Message-ID: <87y09q3fxn.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Cc: Jaroslav Kysela <perex@perex.cz>,	Takashi Iwai <tiwai@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,	linux-doc@vger.kernel.org,	Chris Chiu
 <chris.chiu@canonical.com>,	zhanjun@uniontech.com,	kernel@uniontech.com,
	=?ISO-8859-1?Q?=C9tienne?= Robert <etiennerobert33@gmail.com>
Subject: Re: [PATCH v4 0/4] ALSA: usb-audio: allow user-defined mixer volume ranges
In-Reply-To: <20261214-sound-rfc-v4-0-80db4d88122d@linux.dev>
References: <20261214-sound-rfc-v4-0-80db4d88122d@linux.dev>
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
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCPT_COUNT_TWELVE(0.00)[13];
	ARC_NA(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[perex.cz,suse.com,lwn.net,linuxfoundation.org,infradead.org,vger.kernel.org,canonical.com,uniontech.com,gmail.com];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[linuxfoundation.org:email,infradead.org:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 2DA151F385
X-Spam-Flag: NO

On Mon, 14 Dec 2026 04:37:30 +0100,
Cryolitia PukNgae wrote:
> 
> Some USB audio devices mute the output over part of their reported
> volume range, as discussed for the ECHO-A quirk [1]. This series lets
> users determine a usable minimum without rebuilding the driver and
> provides a table for incorporating the resulting quirks.
> 
> Following the v2 feedback, the device-specific range table and the
> remaining special range quirks are kept in quirk/mixers/range.c. The
> generic matching and range application stay in mixer.c. The table
> can set min, max and res, and retains existing name-based matches
> using glob patterns. The ECHO-A entry demonstrates an interface/unit
> match for a quirk reported through the module parameter.
> 
> The read-only mixer_range module parameter accepts a comma-separated
> list of VID:PID:IFACE:UNIT:min=VALUE entries. For example:
> 
>     snd_usb_audio.mixer_range=3302:12c5:0:16:min=-14464
> 
> The rules are applied after the special quirks and static table.
> Only minimum overrides for ordinary Feature Unit volume controls
> with standard dB reporting and a range available at probe are
> supported. Device-specific dB/TLV and minimum-mute quirks remain
> untouched. The usbmixer proc file also reports the resolution.
> 
> The ESS Technology Asus USB DAC (0495:3042) stays in the special
> quirk handler, which derives the minimum from the reported value.
> 
> The USB audio driver builds with the Arch Linux kernel configuration.
> The v2 parameter was tested on an ECHO-A. Offline tests compare the
> migrated range quirks with the original driver and check the dB
> bounds after user overrides.
> 
> Codex (GPT-6.2) assisted with the implementation, documentation,
> commit messages, test harness and revisions based on review feedback.
> 
> [1] https://lore.kernel.org/all/20261208-sound-v1-1-07249d6ccc40@linux.dev/
> 
> Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
> ---
> Changes in v4:
> - Preserve the ESS ASUS DAC minimum calculation in the special quirk
>   handler, as suggested by Sashiko.
>   https://lore.kernel.org/all/sashiko-outbox-262542@kernel.org/
> - Link to v3: https://patch.msgid.link/20261211-sound-rfc-v3-0-1b82f044f69d@linux.dev
> 
> Changes in v3:
> - Move the static range table and special range quirks to
>   quirk/mixers/range.c.
> - Declare the cleanup variable at allocation.
> - Recompute both dB bounds after a user override.
> - Link to v2: https://patch.msgid.link/20261210-sound-rfc-v2-0-945612822bbf@linux.dev
> 
> Changes in v2:
> - Hold the mixer mutex while dumping controls in procfs.
> - Use a string module parameter and parse it when creating the mixer.
> - Require four-digit VID and PID fields with optional 0x prefixes.
> - Restrict the override to Feature Unit controls explicitly.
> - Convert fixed range corrections into a static table using glob name
>   patterns, leaving the conditional quirk in volume_control_quirks().
> - Add ID-based range matching and show it with the ECHO-A quirk.
> - Apply special quirks before the static table and user rules; limit
>   user overrides to standard dB controls with ranges available at probe.
> - Describe tool usage in the cover letter instead of using Assisted-by
>   trailers.
> - Link to v1: https://patch.msgid.link/20261209-sound-rfc-v1-0-da82e842da35@linux.dev
> 
> To: Jaroslav Kysela <perex@perex.cz>
> To: Takashi Iwai <tiwai@suse.com>
> To: Jonathan Corbet <corbet@lwn.net>
> To: Shuah Khan <skhan@linuxfoundation.org>
> To: Randy Dunlap <rdunlap@infradead.org>
> Cc: linux-sound@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-doc@vger.kernel.org
> 
> ---
> Cryolitia PukNgae (4):
>       ALSA: usb-audio: report mixer resolution in procfs
>       ALSA: usb-audio: move fixed mixer range quirks into a table
>       ALSA: usb-audio: allow overriding mixer volume minima
>       ALSA: docs: document the mixer_range USB audio parameter

I applied all patches to for-next branch now.

For the remaining issues Sashiko suggested, please submit incremental
patches on the top.


thanks,

Takashi
