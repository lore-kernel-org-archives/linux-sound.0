Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111839;
	b=rOcQCoTI11FsxdHy1MquX+Y7BCJCGVRpxmW/FMJDKyWwg97sleOprcr9gIyIEd2zWwBb
	 6WuYu+BTkSsu55+VntSpVUuUYQ3cfdmS/PAev4YqXL40KIt6r2Z62kAxcQtamJdcONGdX
	 Xz92iYCWGN6gxG4/uwE9xCIiwERRdLmep5lnEcTFuYhcb8QTUyITfJbTRZ64ZCCtGOsCF
	 CRCMQ/D1VBL6fev4Pg8u5xenIqu1r5i1juy0bp2F8b1osr0i3YZ10klYaperHwC1wug/3
	 doBR1bAkHx8BVZVoKjeUPvt9tDSWUGFcR84QjvoVrZCLWj/1qPA/jwdijrT27mXXanQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111839;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=XKRF25L+DFkkLf+UCHRZ8YykVds1TzxeJRa0IADe6Ko=;
	b=SvaYJyV1tW+qGpMazBMlmdvKyzeb5isJd7G15wm9Y/nkB/1pWHlM+nJC83N7RPqVu1sb
	 pZdi+T61EN/tSbE1ACt8ugoxOZuoTFkA5GzPCP1VW34GtHEofATZKTV65qZSKVKJ+iuKU
	 H0F/dvjex+HNwymOvnM6m5RfATHOLxbBF7c+tyiJMW22VGE880RL5Y43UJT5KfTsv6oB1
	 vuQDG0qkxpHfqhP4e2Xh3ujui8eimVkq31kzBgS7CjgCCT3o3YT7DWuMiist2OhxbiSc9
	 om4jCjbndQREukMSwD6IZDJAdquuTE5351MO16JDOJoG6WFf5SZki+V+gpw6jJgaVfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=nRp9YhV8;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RplmNeXX;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=nRp9YhV8;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RplmNeXX;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3BAB606A31A;
	Tue,  1 Dec 2026 07:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3BAB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=nRp9YhV8;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RplmNeXX;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=nRp9YhV8;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RplmNeXX
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 8D0B6223AD;
	Tue,  1 Dec 2026 07:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796111836; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XKRF25L+DFkkLf+UCHRZ8YykVds1TzxeJRa0IADe6Ko=;
	b=nRp9YhV8+F//kI1iWTSWekayNZ9GBllkzjjNXVObNNPJL8SoYi7X+v/29UV0ZYD9OG7k1H
	KNbE3Pe9N0YHXklRWKYhaKoqDI83uVSGWznAe2mHxPBFo4ZRkffPHNkbOZMKBiEyIn8uCe
	Pz/WO8fj+N+vCpjyxq1scjnFw8Ub0fE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796111836;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XKRF25L+DFkkLf+UCHRZ8YykVds1TzxeJRa0IADe6Ko=;
	b=RplmNeXXN/SzL7eKn946NXCi/BTXiGsSyC10T3QnGpbg+gSeYB3FzTD3tgnmBOKy8zNgYM
	P3CSW/xsGUljS2Dw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=nRp9YhV8;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=RplmNeXX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796111836; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XKRF25L+DFkkLf+UCHRZ8YykVds1TzxeJRa0IADe6Ko=;
	b=nRp9YhV8+F//kI1iWTSWekayNZ9GBllkzjjNXVObNNPJL8SoYi7X+v/29UV0ZYD9OG7k1H
	KNbE3Pe9N0YHXklRWKYhaKoqDI83uVSGWznAe2mHxPBFo4ZRkffPHNkbOZMKBiEyIn8uCe
	Pz/WO8fj+N+vCpjyxq1scjnFw8Ub0fE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796111836;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XKRF25L+DFkkLf+UCHRZ8YykVds1TzxeJRa0IADe6Ko=;
	b=RplmNeXXN/SzL7eKn946NXCi/BTXiGsSyC10T3QnGpbg+gSeYB3FzTD3tgnmBOKy8zNgYM
	P3CSW/xsGUljS2Dw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1732E13505;
	Tue,  1 Dec 2026 07:57:16 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Bfq4LNt9DmstMgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 01 Dec 2026 07:57:16 +0000
Date: Tue, 01 Dec 2026 08:57:15 +0100
Message-ID: <871p811lic.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: silvio.unkovic@pm.me
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: Add quirks for Sony PlayStation Eye
In-Reply-To: <20261128-pseye-audio-v1-1-b751d7911847@pm.me>
References: <20261128-pseye-audio-v1-1-b751d7911847@pm.me>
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
X-Rspamd-Queue-Id: 8D0B6223AD
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.51

On Sat, 28 Nov 2026 02:22:30 +0100,
Silvio Unkovic via B4 Relay wrote:
> 
> From: Silvio Unkovic <silvio.unkovic@pm.me>
> 
> The Sony PlayStation Eye camera (1415:2000) has a UAC1 four-microphone
> array capture interface with a single 16 kHz rate.
> 
> Reading back the sampling frequency from its endpoint returns garbage
> (e.g. 33186, 17004 or 2199316 instead of 16000), producing a "current
> rate ... is different from the runtime rate" warning on every stream
> start.  This was already reported in 2012 [1].  Set
> QUIRK_FLAG_GET_SAMPLE_RATE to skip the read.
> 
> Its feature unit 3 advertises a per-channel volume control, but the
> device answers GET_MIN, GET_MAX, GET_RES and GET_CUR with a single zero
> byte instead of two bytes, so the driver logs "cannot get min/max
> values" and creates a "Mic Capture Volume" control with a fallback 0..1
> range that returns -EINVAL on read.  SET_CUR is accepted for any value,
> but the capture level does not change: with a fixed range forced in the
> driver, recordings stayed at the same level for every setting from
> -80 dB to +60 dB.  Skip the control via a mixer map.
> 
> [1] "Usb audio - unsuported sampling rates", alsa-devel, 2012-07-10
> 
> Assisted-by: Claude:claude-fable-5-2
> Signed-off-by: Silvio Unkovic <silvio.unkovic@pm.me>

Applied to for-next branch.  Thanks.


Takashi
