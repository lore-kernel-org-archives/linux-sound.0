Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797817017;
	b=d4iqfMaviDk7nLqgf9KBtOJC37+MljeshtW5zPspkVnQDOW/EwhJtB6+Ki1/uWiNZNFh
	 IrjMFoH36K1S50fbFO692VCNBsBaXq5MJ1aAiw6KvZqZ4IT1MblTqh1w/Zio6INhGM1eI
	 /Y2bGLzLrOLXoa2f1Ybkkvq5akZQV27Sfmpt+i9kckAX5IWBnn7b1+gfkr40Tnjt4pQyY
	 7l7EPwEEJxpdl0M4WYjMDOBJduahKbi72OPBE2oii/7mjZnEDWCyVVkfOayKpLrt6LAZT
	 kZ0CLHz5CmDbCwdRofMMp8K89MT9ssFm12aZLvyeF1xbF9N0oH0EtCcVQTfOWJlHcxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797817017;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ltIdL3ZYCt9L9JTK8ZjqT6nT2GcVDC03i5ZePshsfzA=;
	b=EqYgb/7UQ2Pm6mkkMAnQZPa+AdnYC7nkJKGdA6hppr0kpl8Yn5VY0cZpNYGbtwD1IgPE
	 Cr0IYKNqsns4iPcCidI17c9ParGr8qe4MA+ScQJWcc//kKBAO7k/HKF3Mshhm0WHQ241t
	 WBithSvtmVaVkulIusLUhjlbvcCWXEgJepWv2sYAMQSxKPFg/B1HMd+Nl9qEELwEwjkHV
	 6jmefa4pHRpNKSppj3MRPTPVEF0u6xylBwd36vkZAao3yKDt3x5WIN5RB5dnT/D074sk/
	 U80zhbSVKETuAuscSQ0qEXfB+/hkGymMAQWveL808c6NBlpG7VNBPlIErvSzwzYJ+vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WR6UNq1E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37AD0606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 01:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WR6UNq1E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6EC91F000D9;
	Mon, 21 Dec 2026 01:36:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797817016;
	bh=ltIdL3ZYCt9L9JTK8ZjqT6nT2GcVDC03i5ZePshsfzA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WR6UNq1EGxYxKNSnaeVmty7pe2lm7UpARkjLEg9Hm7zznqCErfbYlbHNJBRWyXQJ1
	 tXr5e7cefWe5qCcUcQ7/paMTR2cpQ/UWn1dmiMj8wwvDTK5xQ8l/+uS2XCn1stp873
	 ElxvfSJurMDFnmGnTFWZXjI6QZm3ZZgx9AQNM9Y9OTs3cF5SniIzO7PVrCyh7Vha09
	 ztCAlq5a5pWdkWc1EEV7iQZRSeDIMOWVLLgjfw8VNnr38Ue4lI1dDLoCSdyoCneGVl
	 OeXLSKdsfVjbeWxx03tOul/IMD/hik2VLLFTTqhvuz4jOchcrrRZlpZNrfSnnTtglC
	 42tTq8hXOlFBg==
Message-ID: <sashiko-outbox-280831@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] ALSA: hda: Protect the codec connection-list cache
 with a mutex
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifei Gao" <gyf161023@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261221011723.18120-3-gyf161023@gmail.com>
References: <20261221011723.18120-1-gyf161023@gmail.com>
 <20261221011723.18120-3-gyf161023@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 01:36:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: hda: snd_hda_get_conn_list() hits snd_BUG_ON(added) on
  concurrent unbind
- [Low] ALSA: hda: print_conn_list() TOCTOU logs spurious codec_err()
  and drops output
--

commit f120ed88bd9a1be5a1d80af03bcc98dee86e1b4e
Author: Yifei Gao <gyf161023@gmail.com>

ALSA: hda: Protect the codec connection-list cache with a mutex

This commit adds codec->conn_list_lock to serialize access to
codec->conn_list, copies the cached connection list under the lock in
snd_hda_get_connections(), and switches proc output to use that helper.

> diff --git a/sound/hda/common/codec.c b/sound/hda/common/codec.c
> index 0470f4e085f7b..9df4e75d98a18 100644
> --- a/sound/hda/common/codec.c
> +++ b/sound/hda/common/codec.c

[ ... ]

> @@ -190,11 +201,13 @@ int snd_hda_get_conn_list(struct hda_codec *codec, =
hda_nid_t nid,
>  		const struct hda_conn_list *p;
> =20
>  		/* if the connection-list is already cached, read it */
> -		p =3D lookup_conn_list(codec, nid);
> -		if (p) {
> -			if (listp)
> -				*listp =3D p->conns;
> -			return p->len;
> +		scoped_guard(mutex, &codec->conn_list_lock) {
> +			p =3D lookup_conn_list(codec, nid);
> +			if (p) {
> +				if (listp)
> +					*listp =3D p->conns;
> +				return p->len;
> +			}
>  		}
>  		if (snd_BUG_ON(added))
>  			return -EINVAL;

[Severity: Medium]
Can a concurrent codec unbind trigger snd_BUG_ON(added) here?

On a cache miss, read_and_add_raw_conns() inserts the entry and drops
codec->conn_list_lock before returning.  If unbind runs remove_conn_list()
before the next loop iteration reacquires the lock, lookup_conn_list()
returns NULL with added already true:

CPU0                                  CPU1
print_conn_list()
  snd_hda_get_conn_list()
    lookup_conn_list() -> NULL
    read_and_add_raw_conns()
      lock(&codec->conn_list_lock)
      add_conn_list()
      unlock(&codec->conn_list_lock)
                                      snd_hda_codec_cleanup_for_unbind()
                                        remove_conn_list()
    lock(&codec->conn_list_lock)
    lookup_conn_list() -> NULL
    unlock(&codec->conn_list_lock)
    snd_BUG_ON(added)                 <-- WARN_ON under CONFIG_SND_DEBUG

Under CONFIG_SND_DEBUG, snd_BUG_ON() emits a kernel warning and returns
-EINVAL on the same concurrent unbind race that snd_hda_get_connections()
handles with -ENOENT.  Returning the length (or entry) while still holding
conn_list_lock in read_and_add_raw_conns(), or returning -ENOENT instead of
calling snd_BUG_ON(added), would avoid the splat.

[ ... ]

> diff --git a/sound/hda/common/proc.c b/sound/hda/common/proc.c
> index 3dabdb418c7bf..ce026965bd4fb 100644
> --- a/sound/hda/common/proc.c
> +++ b/sound/hda/common/proc.c

[ ... ]

> @@ -622,9 +622,16 @@ static void print_conn_list(struct snd_info_buffer *=
buffer,
>  	}
> =20
>  	/* Get Cache connections info */
> -	cache_len =3D snd_hda_get_conn_list(codec, nid, &list);
> +	cache_len =3D snd_hda_get_connections(codec, nid, NULL, 0);
> +	if (cache_len > 0) {
> +		list =3D kmalloc_objs(hda_nid_t, cache_len);
> +		if (!list)
> +			return;
> +		cache_len =3D snd_hda_get_connections(codec, nid, list, cache_len);
> +	}
>  	if (cache_len >=3D 0 && (cache_len !=3D conn_len ||
> -			      memcmp(list, conn, conn_len * sizeof(*conn)) !=3D 0)) {
> +			      (cache_len &&
> +			       memcmp(list, conn, conn_len * sizeof(*conn))))) {
>  		snd_iprintf(buffer, "  In-driver Connection: %d\n", cache_len);
>  		if (cache_len > 0) {
>  			snd_iprintf(buffer, "    ");

[Severity: Low]
Can the cached connection list grow between the two snd_hda_get_connections=
()
calls?

Because codec->conn_list_lock is not held across both calls, a concurrent
snd_hda_override_conn_list() (for example alc889_fixup_dac_route() expanding
a pin's connections during probe) can make p->len larger than the allocated
cache_len.  The second snd_hda_get_connections() call then logs a spurious
codec_err() ("Too many connections ...") and returns -EINVAL, omitting the
In-driver Connection output from proc.

Similarly, inside snd_hda_get_connections(), dropping conn_list_lock between
snd_hda_get_conn_list() and lookup_conn_list() allows a concurrent
remove_conn_list() to return -ENOENT and drop the proc output.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221011723.1812=
0-1-gyf161023@gmail.com?part=3D2
