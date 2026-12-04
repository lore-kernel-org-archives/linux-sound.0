Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402750;
	b=CJnjMzB3vs5ClekrMirkL8xH1zoYXyocI6O+yDVM3m4baFzb3LuHjkC0rzk+nIJQnVXO
	 13VzzT3Y37Zw1p1d6qr+Unz1Q3Y3C68MbQfXCE4qIVuPYhRUhnho/DvmPO/udUgrTsfr5
	 6zcSHLZJLvtEk/inonC2KI2vMWHexgNmhwJJqhHHM0Y0Bby5cB/0u3Mh88mQKZMI3gFZf
	 wm0nse99lOCIbjYcdXTslAAPGXrvfwUn7I+HRbsS9savgtqAk8N/npyd+Nw7G3ItxqW6g
	 qleP79i994WCEkWnT09WOd5h3qGy5kMGyUXx69ullo/ux9BoHmKl4gZOy24TzDrxzmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402750;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=Zn2TC9q3/r5/MMxLB2oLSNSzskJbPebyCkTIXX7SrfE=;
	b=4UOcJehuORTPscHa+mkkRbQ/WyBU0hYOSgujpTN2XgARX9ky4Hm1PLBqHKZadSDJUA8t
	 M1sJbT1TFUBfUY9/ETPlURN38ZBRFh9YBL4UCVfwDtWbaNkTBQnBajOPzhDQ4oIdIO3mF
	 0b+jn3Uq6aJFLeoFZTjrCrYAqJNRzDcNufF2eI7VkKNbuy1AZjmAKYeSiSuzabB8rT+Vm
	 vWsTx9/LBBOPa7DQRE3tOnHxuUavwERxi7rEYiNad2BkwDqbiAE+NXqUaxc7YzWgA0ulo
	 tq2Z8qrNS44hWwoYPpqWGjcLPfvOTKlE3uOFdiIhe0vn/TA0iHaYEm8nL+lwWeSQ+BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=irwivej5;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=sJlNzH8M;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=irwivej5;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=sJlNzH8M;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D646606A322;
	Fri,  4 Dec 2026 16:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D646606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=irwivej5;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=sJlNzH8M;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=irwivej5;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=sJlNzH8M
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id B01BD5D35C;
	Fri,  4 Dec 2026 16:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796402747; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Zn2TC9q3/r5/MMxLB2oLSNSzskJbPebyCkTIXX7SrfE=;
	b=irwivej5mkC7+GOmBeGichTXOY8lW6ElLl6Ytb76TlZxBdYBRWwxn0wNGMxCKR+XzwJGjJ
	2iq1RMu6b2rD6eSJ8R7x1uBPL+X/WZFKikOC4T853kypM6cFb7s1gmhRVNRNsiOkoLS+i/
	8VK19keuB2X/WyNm1s5A1ZHcByzDQgU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796402747;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Zn2TC9q3/r5/MMxLB2oLSNSzskJbPebyCkTIXX7SrfE=;
	b=sJlNzH8MMNsPN3wkOlCSo7zY7Z1B5/UxkO5yKoTHDnEgu7Af3X9KXl8nnKjSEtxmSpnM/T
	YtaeFd5HEKgYS+AA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796402747; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Zn2TC9q3/r5/MMxLB2oLSNSzskJbPebyCkTIXX7SrfE=;
	b=irwivej5mkC7+GOmBeGichTXOY8lW6ElLl6Ytb76TlZxBdYBRWwxn0wNGMxCKR+XzwJGjJ
	2iq1RMu6b2rD6eSJ8R7x1uBPL+X/WZFKikOC4T853kypM6cFb7s1gmhRVNRNsiOkoLS+i/
	8VK19keuB2X/WyNm1s5A1ZHcByzDQgU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796402747;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Zn2TC9q3/r5/MMxLB2oLSNSzskJbPebyCkTIXX7SrfE=;
	b=sJlNzH8MMNsPN3wkOlCSo7zY7Z1B5/UxkO5yKoTHDnEgu7Af3X9KXl8nnKjSEtxmSpnM/T
	YtaeFd5HEKgYS+AA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 67C941342D;
	Fri,  4 Dec 2026 16:45:47 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id fRNjEDvuEmttUgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Fri, 04 Dec 2026 16:45:47 +0000
Date: Fri, 04 Dec 2026 17:45:46 +0100
Message-ID: <87y0a5ro3p.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Cc: perex@perex.cz,
	tiwai@suse.de,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH] sound: Add a generic result header
In-Reply-To: <20261204114122.4465-1-sreekuttan2156239@gmail.com>
References: <20261204114122.4465-1-sreekuttan2156239@gmail.com>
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

On Fri, 04 Dec 2026 12:41:22 +0100,
Sreeraj S Kurup wrote:
> 
> Add include/sound/snd_result.h to provide a common result
> structure for sound APIs.
> 
> Some sound APIs return unsigned int values but also use
> negative error codes to report failures. Since the return
> type is unsigned int, negative error codes are converted
> to unsigned values. This makes it hard to tell whether
> the returned value is an error or a valid result.
> 
> For example, returning -1 from an unsigned int function
> produces 0xffffffff, which could also be a valid value
> returned by the function. This makes it difficult to
> handle errors when the full range of unsigned values
> can be used.

I guess this is specific to HD-audio verbs, no?
Do we have multiple such cases?

> The new result structure uses a type field to identify
> what kind of value is stored. It supports error codes,
> signed integers, unsigned integers and pointers. Helper
> functions are provided to create each type of result.
> 
> This allows sound APIs to return errors and different
> kinds of values without using special values to indicate
> errors.
> 
> More result types and their corresponding helper
> functions can be added later as needed by other
> sound APIs.

I'd like to avoid this kind of things.  First off, having a union of a
pointer and integers can be dangerous, as they can be different sizes.
And, for a pointer, we have already solid macros to deal with the
special pointer values indicating errors.

Then the rest is signed/unsigned integer, and we need no special
macro.


thanks,

Takashi
