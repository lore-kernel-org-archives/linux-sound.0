Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111329;
	b=DEy3azp2D89qX5XQEMjrBvXauzF2UfKZcL0leX41L+PZAXUlVBgOUU0yOpTfA5oIcQuE
	 85YiyBx7/Au3VqcIRFzXWXc9OYA7roKt+4DUsUH5/BTXuzsWnAtyFhlw5FvjZ5jO3DOVA
	 o03nQrkXA6AyN/UG/p/nk6pMNibXwyQTP3R8J+Q9IyQ441Q+Kn0haJ3yca7gz4hUPQmc4
	 NNW6Zbk5HSTdwD1+4P2u87CD18vkX7IAlo9D22OU02G1m81v3uaTbyEaKTcXNAIIRQP/N
	 SFdnH6tHczUzxJEh29vX03hk/2TnKKkauptUHzRlG1zh+ctYGEj2XIpXSkN9piTTUMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111329;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=qUeane0xoM5/u7BSaBJlJeeBpDSxMYBthzwB2RQ4SaM=;
	b=XJwOPek6Taxx2sAUIAp49doxCFObK0M3F7WfOJk33uBXqRlyms/WMY9dehvL/QaIg3c/
	 Ak2oGG+VT+X50Qiooq7rLqwz4NXVyXB0xp1A5rcYGFtQmdq8gqRZ30ZiqIjwDSjxJ92rV
	 qlpqDolGd9kG9pF6IVLG0DlPDHBh9fsH4j5HwMys87mQUn05rW+UE4y5d2vDdL5uuRXOh
	 OmUBfrtbd6BW6sjInGGz+NLAYBfhjy+9njFrH7UdBqLbeQF2HQogFrM9nVgW16sUPhtDJ
	 TYd0fuFfdB9JLdHAApc5OUtTkm1Xkb76pNz7FVDfoBxb12ClocPt1efeYGL4yUzA0Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=G8TPxVbQ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jGru6sAF;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=RCjEr0gv;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=F0FLZCIb;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F33D6606A33B;
	Tue,  1 Dec 2026 07:48:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F33D6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=G8TPxVbQ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jGru6sAF;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=RCjEr0gv;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=F0FLZCIb
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id EACC31F78A;
	Tue,  1 Dec 2026 07:48:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796111324; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qUeane0xoM5/u7BSaBJlJeeBpDSxMYBthzwB2RQ4SaM=;
	b=G8TPxVbQY13BpZ6IqJf6SpCfqWkX9UGunTnoT58X+9kagjn40qGtxIexAThwe8xfmRpSwp
	Tdfx8Og9yGzVKnph/nKEsbzW6ahnWlZlUPJ3LSh0T9UBYCgdwmCVYlar8TyGPTCwwa7NaM
	TnOBTWSRVgOlHI95qUh0v+DjAZDZBdc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796111324;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qUeane0xoM5/u7BSaBJlJeeBpDSxMYBthzwB2RQ4SaM=;
	b=jGru6sAF3lT4xAZsdrlxHc0ij0qj93CY0koxU3wQ0JhJ3zWwTbzVhNuOwHBct22D/EplYQ
	Quuun8KbnEqY6LDg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=RCjEr0gv;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=F0FLZCIb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796111322; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qUeane0xoM5/u7BSaBJlJeeBpDSxMYBthzwB2RQ4SaM=;
	b=RCjEr0gv3sS0m8WN0IFZnKpEqwFBmQD4zMNtoaCQn9Z6emu2NNEgBr/tSG1o6tD3lm4DWj
	YBvlWjtjMELAiJhZFSqmlhViU9PZyHH+kIaEuiN5GuwQj6wL/v4hdwNnbBUjDNGqcUg/+Z
	cuPwPYGtDo8dzezP+/mGgYaacn3ErKs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796111322;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qUeane0xoM5/u7BSaBJlJeeBpDSxMYBthzwB2RQ4SaM=;
	b=F0FLZCIbfZhyRHYOBgaZC65kGZHl2io3YAHCKl0v2aNU2jzApg798CRf1Fy57sIOHo2Arj
	KwBlbK8qkG50uCBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9D8E6133F6;
	Tue,  1 Dec 2026 07:48:42 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id t9fvG9p7DmttKgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 01 Dec 2026 07:48:42 +0000
Date: Tue, 01 Dec 2026 08:48:42 +0100
Message-ID: <87ecc11lwl.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Ziheng Wei <zihengw03@163.com>
Cc: "Geoffrey D . Bennett" <g@b4.vu>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: FCP: avoid leaking uninitialized heap memory in fcp_ioctl_cmd()
In-Reply-To: <20261130103301.1383807-1-zihengw03@163.com>
References: <20261130103301.1383807-1-zihengw03@163.com>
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
X-Rspamd-Queue-Id: EACC31F78A
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	FREEMAIL_ENVRCPT(0.00)[163.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_TO(0.00)[163.com];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[6];
	RCVD_COUNT_TWO(0.00)[2];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.51

On Mon, 30 Nov 2026 11:33:01 +0100,
Ziheng Wei wrote:
> 
> fcp_ioctl_cmd() allocates the request/response buffer with kmalloc(). If
> userspace invokes FCP_IOCTL_CMD with opcode == FCP_USB_REBOOT,
> req_size == 0, and resp_size > 0 (up to 4096 bytes), fcp_usb() returns 0
> early on -ESHUTDOWN or -EPROTO without writing resp_data, and
> fcp_ioctl_cmd() copies uninitialized heap memory back to userspace.
> 
> Allocate the buffer with kzalloc() and zero resp_data on the early-return
> path in fcp_usb().
> 
> Found by LLM-assisted static analysis and compile-tested on x86_64.
> 
> Fixes: 46757a3e7d50 ("ALSA: FCP: Add Focusrite Control Protocol driver")
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

Applied now.  Thanks.


Takashi
