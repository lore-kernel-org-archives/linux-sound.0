Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656776;
	b=aU1xxW35wg9B1AOeVxng5ZPoAYtcdwF168pP18Rt6yRjQUZQziZuuQ9ljaH4WAFE0apS
	 2R9x26WgW9fwICtVfAP5D+LgWRfBMO3/6OkAOWkPYovZys6jlkhtfWAmpzdae6ZUf5IXy
	 4P8IaSz0YdmB79+0Pub7R0CYpDWIJZVvPGKqJ+oscuI9s+2kqEcm/lWViDTgiAIjFYE8h
	 9Y8Bp5QNbtp4QWl9qqYgCBnXYSOEYNkQKUpBap4VBszxD6vi1FzGMN9ZCNyes9YE8GJ0D
	 rpZXjpjLheNOuCATG47k1fr28FL3D/K1O0sDkB77zJbGJOfXkjrdh0/uHiyCxIOErIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656776;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=vqCSO6Cdo18okwPgTp1Tcvo+NSQH5ngf1Es6Eqi/SlU=;
	b=XXr5Tp2nr0NA7jY4OrbKXfZhrKfEj9NgmcSU4xrnQiqdXuV9URbCcQrcZE07bUEfmJM3
	 dqq70sKQV+VL63gyEyjkCO7O3nxFi1tFrcjQwPp5S1bMaq5N67Gp3hfcC7GNCMkxDmMfl
	 hGN8MXwetce3AjDb5dYAhIqnlAbw0tCQ/24U75Y7lCr3foXFQXJ5NAdz72p+RCzW/5wX8
	 IJEJxjzShNYoyXAj3cJPW95lvsy9g3imUcz8gY8Pxsw2I6TZuC7mTx2pJJ6PlvC9h2Kuw
	 1bK/FDo+t7PE2OXxHgV5fFwvOo8MQ8LcxEMWD4Fmb+jqmJiRwNT/IwdKzbVc21Lv4mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zIcyBOst;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1IrgIMTE;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zIcyBOst;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1IrgIMTE;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94CF5606A680
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 15:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94CF5606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zIcyBOst;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1IrgIMTE;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zIcyBOst;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1IrgIMTE
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 9839A1F7EF;
	Mon,  7 Dec 2026 15:19:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796656773; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vqCSO6Cdo18okwPgTp1Tcvo+NSQH5ngf1Es6Eqi/SlU=;
	b=zIcyBOstMI73n9u0AnXz3ILKV86UMoPV7h1IbgbQbIPODQxvawLII0ygRj/W9e6iCW4xdC
	CUk7XXS2o9o4oFZ8VTcTRAGw6sOs5ua7mE9Exe6mso36K4dPkUYP4X3X2evwWkNbZB1hab
	bph9jWRfBLUASGuJSwFng3+GWkX4J3o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796656773;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vqCSO6Cdo18okwPgTp1Tcvo+NSQH5ngf1Es6Eqi/SlU=;
	b=1IrgIMTE+0q4qu59tTIqmRvlb+VHsajafnqD49rwYQCcXxeamVxI6c/I/djq6jAMauMI4U
	d3F+vZRXOgiyHgAg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=zIcyBOst;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=1IrgIMTE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796656773; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vqCSO6Cdo18okwPgTp1Tcvo+NSQH5ngf1Es6Eqi/SlU=;
	b=zIcyBOstMI73n9u0AnXz3ILKV86UMoPV7h1IbgbQbIPODQxvawLII0ygRj/W9e6iCW4xdC
	CUk7XXS2o9o4oFZ8VTcTRAGw6sOs5ua7mE9Exe6mso36K4dPkUYP4X3X2evwWkNbZB1hab
	bph9jWRfBLUASGuJSwFng3+GWkX4J3o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796656773;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vqCSO6Cdo18okwPgTp1Tcvo+NSQH5ngf1Es6Eqi/SlU=;
	b=1IrgIMTE+0q4qu59tTIqmRvlb+VHsajafnqD49rwYQCcXxeamVxI6c/I/djq6jAMauMI4U
	d3F+vZRXOgiyHgAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5766A137AC;
	Mon,  7 Dec 2026 15:19:33 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id WDrLC4XOFmuIHQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 15:19:33 +0000
Date: Mon, 07 Dec 2026 16:19:32 +0100
Message-ID: <87a4mhqfsr.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: =?ISO-8859-1?Q?Pr=E9nom=3F?= Ahmed <ahmedabdelmoumen05@gmail.com>
Cc: Takashi Iwai <tiwai@suse.de>,
	linux-sound@vger.kernel.org
Subject: Re: [REQUEST] Add Reported-by tag to d9e82ee7fd51 ("ALSA: pcm: oss: Prohibit linking from/to OSS substream")
In-Reply-To: <CAN+TWHTgfPbZyUb3mJtu45tznnrNHgEd1WtAw4_71K6jw46xCQ@mail.gmail.com>
References: <CAN+TWHTgfPbZyUb3mJtu45tznnrNHgEd1WtAw4_71K6jw46xCQ@mail.gmail.com>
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
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_THREE(0.00)[3];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 9839A1F7EF

On Mon, 07 Dec 2026 16:07:20 +0100,
Prénom? Ahmed wrote:
> 
> Hi Takashi,
> 
> Thank you for picking up and merging the four ALSA PCM OSS fixes into
> your sound tree.
> 
> Three of the four commits carry a Reported-by tag crediting me:
> 
>   c4790521209b ("Avoid forcibly changing to OPEN state at hw_params errors")
>   b65a25d2ac32 ("Reject hw_params with buffer size changes while mmapped")
>   5e851184a088 ("Prohibit buffer (re-)allocation/free during mmap")
> 
> However, the fourth commit is missing it:
> 
>   d9e82ee7fd51 ("Prohibit linking from/to OSS substream")
> 
> Could you please amend that commit to include:
> 
>   Reported-by: Ahmed Abdelmoemen <ai@drag-and-code-tunisia.com>
> 
> before the for-linus branch is pulled into mainline? This would ensure
> the credit is in place when the kernel CNA assigns CVEs after the
> stable backports.

That patch has little to do with your report, so I didn't put the
faulty Reported-by tag.

Also, the patches have been already in Linus tree.  So no way to
rebase.


Takashi
