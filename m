Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804136;
	b=dw5z3SMAATRSPEZ3pviCITkO1pMhfSCVxnIqmfJOc4iUlcydFWRc5R0pm6YNprXNBJyQ
	 jwCIxWnHkwGbRSml34NmJiQbcmR6SPGmauPQ4vzXK2fQGDBtEc4c8e9YPKS4f8U6W3NHx
	 vDAoW3Js1mukbL7AZdeAz6qb79Kf5wDR7U0Pw4pwQ56aWYF+CWD3wqr/bfCyGN17dh+6I
	 uSjW+QP+LLxZdSSPqywLd56kx3LH3ez/YfDKnRFr8Ca7fKIfE1CiY4WSFxyCpZgAjV+Gj
	 EePNOM3bqDvW9fkBL15xFzSMeg2t5wQGR3mMreVEcH9eejv5NGJd0tFgo7+YvcGqINw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804136;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=AJhQjJMRjO5UsEn79L3ohZCpdmUDey6QxQyf2KLW9Mk=;
	b=FqDzmnHV/ByudXZ3Qg945jUsq2LU+AgxpKp0tS91bNX2wp59rrjQP1OM+VlymNRt/Dt/
	 9IctpXoZ1N2BKIHPkyp/o3MOgVK4g8Nl/JNBM0w/kXBML30I4yNbo2dM0W07xbsPhGc/E
	 ufRcf8+EZntVpse1Q6OpxwPJlmNBLW65y8cQoXbGYzzeApZj65v/k5jprwUhu/ol3CTCZ
	 o+oGTsMw2roEMp5FvonGsbLThYvkc1A+nWcqtj2U/zgckqbDLPVpsOSqWOmONkACF0I0C
	 MtSfsf65ZjJ3uCeP2AANUQI8cIg2JhLnfpua/S4IlmlOj1aSzaF/ILQeKUP6wyFBdMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dVWNsHVN;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MQXsxAYT;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dVWNsHVN;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MQXsxAYT;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87579606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 08:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87579606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dVWNsHVN;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MQXsxAYT;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dVWNsHVN;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MQXsxAYT
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id A5E981FDA3;
	Wed,  9 Dec 2026 08:15:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796804133; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AJhQjJMRjO5UsEn79L3ohZCpdmUDey6QxQyf2KLW9Mk=;
	b=dVWNsHVNF+D1yKruUUQ+ieo7o92VJZQnOygg1KEzLP4AOfErF13ppghYFyO+ErZe3I0AzW
	NvCwjhPPOQFUkftqbcbMMffeXxl6oVcZnd4OJC8leOE5NCd5RUDlda/ySOO9BMcZ4YHJMl
	AWFIY0Bk5nhxKj7pG4Vz1sgv0+AkoxE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796804133;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AJhQjJMRjO5UsEn79L3ohZCpdmUDey6QxQyf2KLW9Mk=;
	b=MQXsxAYTgqfd3araL9AXm3Kewlq0Y7k79MY1XoekRpFSa/fC7XtMlJ01T8TQKHHIjzJ3No
	r0XNF7I7f4BcNCDQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796804133; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AJhQjJMRjO5UsEn79L3ohZCpdmUDey6QxQyf2KLW9Mk=;
	b=dVWNsHVNF+D1yKruUUQ+ieo7o92VJZQnOygg1KEzLP4AOfErF13ppghYFyO+ErZe3I0AzW
	NvCwjhPPOQFUkftqbcbMMffeXxl6oVcZnd4OJC8leOE5NCd5RUDlda/ySOO9BMcZ4YHJMl
	AWFIY0Bk5nhxKj7pG4Vz1sgv0+AkoxE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796804133;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AJhQjJMRjO5UsEn79L3ohZCpdmUDey6QxQyf2KLW9Mk=;
	b=MQXsxAYTgqfd3araL9AXm3Kewlq0Y7k79MY1XoekRpFSa/fC7XtMlJ01T8TQKHHIjzJ3No
	r0XNF7I7f4BcNCDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 47E28134AB;
	Wed,  9 Dec 2026 08:15:33 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id QMIuBiUOGWvcAwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 09 Dec 2026 08:15:33 +0000
Date: Wed, 09 Dec 2026 09:15:32 +0100
Message-ID: <87wlpic1jv.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Sungwoo Kim <iam@sung-woo.kim>
Cc: Jaroslav Kysela <perex@perex.cz>,	Takashi Iwai <tiwai@suse.com>,
	=?ISO-8859-1?Q?Jos=E9?= Relvas <josemonsantorelvas@gmail.com>,	Chris Chiu
 <chris.chiu@canonical.com>,	Dave Tian <daveti@purdue.edu>,	Takashi Iwai
 <tiwai@suse.de>,	linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: Fix incorrect fixup definitions in alc269
In-Reply-To: <20261208222448.2933219-1-iam@sung-woo.kim>
References: <20261208222448.2933219-1-iam@sung-woo.kim>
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
	RCVD_TLS_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_SEVEN(0.00)[8];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_CC(0.00)[perex.cz,suse.com,gmail.com,canonical.com,purdue.edu,suse.de,vger.kernel.org];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Level: 
X-Spam-Flag: NO

On Tue, 08 Dec 2026 23:24:47 +0100,
Sungwoo Kim wrote:
> 
> Fix two incorrect fixup definitions in alc269_fixups[].
> 
> The pin configuration table is missing a zero-initialized terminating
> entry, which can cause the pin fixup handler to read beyond the end
> of the array.
> 
> Additionally, ALC236_FIXUP_DELL_DUAL_CODECS incorrectly specifies
> HDA_FIXUP_PINS instead of HDA_FIXUP_FUNC while providing a function
> pointer in v.func. This causes the fixup handler to interpret the
> function pointer as a pin configuration table.
> 
> Add the missing terminating entry and correct the fixup type.
> 
> Fixes: 35fdc6e1c160 ("ALSA: hda/realtek: Add subwoofer quirk for Acer Predator G9-593")
> Fixes: a4517c4f3423 ("ALSA: hda/realtek: Apply dual codec fixup for Dell Latitude laptops")
> Signed-off-by: Sungwoo Kim <iam@sung-woo.kim>

Applied now.  Thanks.


Takashi
