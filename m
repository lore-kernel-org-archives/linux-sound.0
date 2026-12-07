Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634318;
	b=luukcw8MDJQsL/qw3GA7yYbMoJ+wCdD7JKO2zxaIDLUyjrsYPMsvKnQgQnqF/Hv5TLnW
	 yY0CVePaLKpAPqmqMPZAYRdn1/Yl8h5ClKm7wK4peYbtlsWTx1CfR2nUXQk2xUCQQyT+j
	 TMSa0ta2MOuvom22XRolp/JZBlIveJ4TuRNd5qdqWa2h7ZdeR/vx/m5yJpdGvIIqdWg+h
	 bpNEJ3YVygqIdWedSxUFqL3BohXLKpB65JDFHTXdO45ge/Up7z6pjWIeRQ4EJBt61sud5
	 cpFJpHiqWj67QzFjwlevWmBatgSlZbX3C5f2yxyD1IYmBpBXqp0UirtF0uLU9kfAbEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634318;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=EuHNQGiWrj8HmEso2orUX6iUghYQEK+pb8dwPNMd9Q4=;
	b=v88NWCMde8YVcGEgNK86ewOQuRq1CHMdkSVKbnouuLwVjGW61NCAoO5Xw9PemvfD/+7Y
	 4EZncMYDXkUHUa3bzoRtJFFhFE82+OYLxzTM5H6NgP0kQQ43Myk8/fKtgTziX8kXXogd2
	 w2OdycfuM//oBX+Xm+vBJIGgg8xrBMPTn60Ne4GgZJo9tMVZFCY6EudQ2Oan/ivndxbHu
	 q2g59bkt6i6FIIG1K6bKjcdcdjW6DwJEJMkjvdiCgyIKwW0AWHjiTNPKRr0cZbgV+L71F
	 mEzDB5AYbc1BUsVaioMUP+4YcFWXW6EQCvEiOkt/zdqS/9vbQM7ZZUndEQFJ855CuTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FaVwlITj;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HMN7w5cz;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ma7mmnmX;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=q1xx8tNA;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF4A6606A31D;
	Mon,  7 Dec 2026 09:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF4A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FaVwlITj;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HMN7w5cz;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ma7mmnmX;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=q1xx8tNA
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id CC2E760292;
	Mon,  7 Dec 2026 08:59:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796633988; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=EuHNQGiWrj8HmEso2orUX6iUghYQEK+pb8dwPNMd9Q4=;
	b=FaVwlITjFo1WfN6Bhyk/K+pnEx9v0xpNRm1YGIu6WIic+mvDJe5G7L3bYgHv3Jf4/L6miS
	0ppgVZ36xwAIdiJUnvel/HhfSLw9zTpvCwb19gRyX3HiY7RCkT4/IvCPbQlQbvUr3D0vN/
	gjshtOQ/UqADKicUPj/mz+Fikdg/X/U=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796633988;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=EuHNQGiWrj8HmEso2orUX6iUghYQEK+pb8dwPNMd9Q4=;
	b=HMN7w5cz34cuYAPwkenQN/0FhPkKHJ2CvOL6g+YWVMK/zs/PC8cd3WHLRM5pTd5DTU9d/p
	Ms9kSFhWtvss/pBg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=ma7mmnmX;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=q1xx8tNA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796633986; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=EuHNQGiWrj8HmEso2orUX6iUghYQEK+pb8dwPNMd9Q4=;
	b=ma7mmnmXkbkwseaDHuLk55BLft3IHf0lSKKROnKKzE8iTKCIiiBXvXeAH+SkxEYrfqrqAb
	Cr+5MXE7IXndQ+yItvb1p9cRVibrTLPEoxgsVKaOat4GDOP+sy1YvQg07PzO/+wXAAirtj
	70jb2I0RtSTNg9bzHV/hu6Netd5W6Mw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796633986;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=EuHNQGiWrj8HmEso2orUX6iUghYQEK+pb8dwPNMd9Q4=;
	b=q1xx8tNAv706wT4cZ6oAyytSwcauiRcgKJumZPdH5NRJ4egiQrGeaeyRWD76r/CIBbD+LV
	1uEWDkn+hyKZrXDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 594AE13736;
	Mon,  7 Dec 2026 08:59:45 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id YnD8DYF1FmueEwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 08:59:45 +0000
Date: Mon, 07 Dec 2026 09:59:44 +0100
Message-ID: <87tskpqxdr.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Cc: perex@perex.cz,
	tiwai@suse.de,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH v2] ALSA: hda: Reset jack_detect on failure
In-Reply-To: <20261204090300.3099-1-sreekuttan2156239@gmail.com>
References: <20261204074922.2913-1-sreekuttan2156239@gmail.com>
	<20261204090300.3099-1-sreekuttan2156239@gmail.com>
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
X-Rspamd-Queue-Id: CC2E760292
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
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_TO(0.00)[gmail.com];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	RCVD_COUNT_TWO(0.00)[2];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.51

On Fri, 04 Dec 2026 10:03:00 +0100,
Sreeraj S Kurup wrote:
> 
> Reset jack_detect to 0 when enabling jack
> detection fails.
> 
> This allows a later call to try enabling
> jack detection again.
> 
> Fixes: 01a61e12b460 ("ALSA: hda - Create jack-detection kcontrols")
> Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
