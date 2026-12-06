Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555372;
	b=dx+X2khbxJhz7/eH3LYpGau8VKGObauCjfeLeizI1AvVFGEYkQB3xgV/XiBAb53TlRJq
	 t8M/ZD2WeOtE/+hwL4LgroCpCgSyI4BK6V/eODCEizjo/s7ngZ2ecCNxkDMazRKQUhMzd
	 J93tBbTWNH96JgwHxIcx80XrJObx0RnhKQdu6pvq1KnSbzDKvVFnAdUbX8FKNRwzyHfKf
	 Rriy+eeRRg0K7YxNkGcWCgihsgu57b5OCixno8cqrL2kYoI5nOXRMbNEmGX2ekWbht/7k
	 n6GWnnPFw6FssH4FJYw5x0ZT5Mq0TEUGk3f67L8iF0AgIk/BlZj12rLajbtkyquYQ0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555372;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=MyX8s4JU95o+U02S53doPQS1PdYEv0FOlgvqTjOlKcI=;
	b=1vLu495voXbw8MK3Vej/XNXpnZRMYFtrlC2VSho4hHh+hcf7bwLVP/HvjTOnLI85o5Ht
	 ZGOko0bj3TNwZwitAWrpRZkm+XoU+bhgCJf7+e6T5aCHR8Z+TV8viWXkBkSTM30qQw8mt
	 /++UHkb2Q3cq3QHWHC8v6Tv3IkYTe+wL8XVIYX4u4LZHT/ef/KnSuve+Zqe38chHZWVeR
	 gl6hhFpBBiyuXDfWzIRF7oNIlZJUM+Zdq+R//w0CGXN+ly3zb/Lys9W+hAUcxu+n0zosH
	 LdgjKzSQaNaUvCMMsUHSlmxNmJqslio7Pkp8DdliU0uk1qIf8qGTMBKTIq/3rbBOrcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zuefMgZZ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="A/09fWmW";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zuefMgZZ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="A/09fWmW";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D86606A31F;
	Sun,  6 Dec 2026 11:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D86606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zuefMgZZ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=A/09fWmW;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zuefMgZZ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=A/09fWmW
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id E6AD0337BD;
	Sun,  6 Dec 2026 11:09:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796555369; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MyX8s4JU95o+U02S53doPQS1PdYEv0FOlgvqTjOlKcI=;
	b=zuefMgZZ1+e0spOJEryoFvXGQpQ7nvvqjVM/FUIM45IgBapcWzaGN2g676z2Sa+LMk9nWI
	a93+5fCYFVUmtr/2t+605mGsltL6xBJExVVHppLz1dbnsbAGOorod3MeVAmfMywZx23AbF
	7Mzd+lb8uwUF8qODTyfdzn9CxkYUMCQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796555369;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MyX8s4JU95o+U02S53doPQS1PdYEv0FOlgvqTjOlKcI=;
	b=A/09fWmWwQ6Kp6x8FluUT8WIef8ZQPJ80dXBtM1ZA6kk9bN6hvoOKgD3FNyJ8VDRah8Fc9
	MdpULts/XJL2u2Cw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796555369; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MyX8s4JU95o+U02S53doPQS1PdYEv0FOlgvqTjOlKcI=;
	b=zuefMgZZ1+e0spOJEryoFvXGQpQ7nvvqjVM/FUIM45IgBapcWzaGN2g676z2Sa+LMk9nWI
	a93+5fCYFVUmtr/2t+605mGsltL6xBJExVVHppLz1dbnsbAGOorod3MeVAmfMywZx23AbF
	7Mzd+lb8uwUF8qODTyfdzn9CxkYUMCQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796555369;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MyX8s4JU95o+U02S53doPQS1PdYEv0FOlgvqTjOlKcI=;
	b=A/09fWmWwQ6Kp6x8FluUT8WIef8ZQPJ80dXBtM1ZA6kk9bN6hvoOKgD3FNyJ8VDRah8Fc9
	MdpULts/XJL2u2Cw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 961771352B;
	Sun,  6 Dec 2026 11:09:29 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id TEJRG2lCFWu2fgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sun, 06 Dec 2026 11:09:29 +0000
Date: Sun, 06 Dec 2026 12:09:28 +0100
Message-ID: <87a4mism1j.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Cc: perex@perex.cz,
	tiwai@suse.de,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH v2] ALSA: hda: intel: Validate master count before creating link mask
In-Reply-To: <20261205151840.2821-1-sreekuttan2156239@gmail.com>
References: <20261205143113.2888-1-sreekuttan2156239@gmail.com>
	<20261205151840.2821-1-sreekuttan2156239@gmail.com>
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
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Level: 
X-Spam-Flag: NO

On Sat, 05 Dec 2026 16:18:40 +0100,
Sreeraj S Kurup wrote:
> 
> The driver uses GENMASK(count - 1, 0) to create the link
> mask from the mipi-sdw-master-count ACPI property.
> 
> However, the link mask is created before validating the
> master count. If firmware reports a count of zero, the
> unsigned subtraction count - 1 underflows. If the count
> exceeds SDW_INTEL_MAX_LINKS, an invalid link mask may
> be generated.
> 
> Move link mask creation after the existing count checks
> to ensure the count is valid before calling GENMASK().
> 
> Fixes: 71dce222d586 ("ALSA/hda: intel-sdw-acpi: add support for sdw-manager-list property read")
> Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
