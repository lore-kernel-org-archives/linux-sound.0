Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257199;
	b=uLz3joX0DG7k3h91swFS85+sxBdd0sqXGARE/1UbTs3no/ouycJT1lKu4ez6pqXs+5uu
	 ngQdl2DCGAhlhVXskt94FPV/XVk37tETYdsHDf8ziQvmAksA43xcMnGacWh+BhQOfUicv
	 KTzhrKiBP3n4boRoEKtC5D0nlYIs6zDyIyMWqQVyCbjaWZkM74mziDH6MvIqk7pOywdCA
	 zWpqSF7HGiiRe2nhFD66Fx5PB1Dn+KxKILEEOsBiy055LqcOs7KcIDT3CtjF9M4AE4loY
	 PvYzU23HQjrWPKHu7P2DzdUiT4qM9nF7pSfmA9tPOFXZL9ZCT8mmlMmT/9qaPxzZSSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257199;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QGwi7b1oLMomc+ALJIqISYDv/TX31cy3ldjXDt8jB9E=;
	b=3fuG036x+/+HTcg57IehJFe6yP0e9brxrIuxqtweXHngHK5VUZSDdY4GFdB95nxRxQY2
	 DjpvtxI0dn9jdgPIylF9Fj85fmuve/vO2Mom2AuvGlk+HwpDZPy2h/Db6WvHQcQfUfHIY
	 2kcVHud7EDH348XScCdzYfUfQkesQywCCZv7l9o+T1da08Gq/Iifu77Mdc+y6rxd4xt/b
	 DTNE3ztuYYGW/EbT+WcKOl7ojxg5qivoUTimMQCcLHE9WlmM4pCaQoo4W2mm/HYuY6eHO
	 0JqFeRHqc8bwNttbJpASHGtgnlw/PY+wkQ+JoKrr9gOn0cvBEO9N3E9jXqggXy2AIvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JNDdsw65;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D2E606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 14:06:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JNDdsw65
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6D911F01563;
	Mon, 14 Dec 2026 14:06:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797257198;
	bh=QGwi7b1oLMomc+ALJIqISYDv/TX31cy3ldjXDt8jB9E=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=JNDdsw65KvycJRrHxX4G6lOSqK9cvfWARf+G+fRkMvLaLc7kuLyTRwjJjaa0wMBlI
	 49fMWjKNNJkjvQ4lJK59w/gbAaLmiEiDQ/CrSKQgc0Zjm729aLWF8OVwpraltsimZq
	 r/nk13ZKOdnlVLnznf/ChK9rj889U76yiHqnm7bU2lwqVmZP01jtqECawxgm/8KR86
	 IoEUh99BZC8SzPdQ2gtn/41/9eFjzEzyKdOyitjtMMwFL+mQT9w+7QT0MTq1S6gDMd
	 6wQbIxtwcjIvaeIXJT9LlQsbayecfZMpoW81O2SaFua6WNcvzuJCm5uqXnveeS/9fv
	 jN8THvJ2xFSzQ==
Message-ID: <sashiko-outbox-268667@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 RESEND 5/5] soundwire: stream: Fix bandwidth leak in
 multi-link aggregation failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bard Liao" <yung-chuan.liao@linux.intel.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261214134944.166619-6-yung-chuan.liao@linux.intel.com>
References: <20261214134944.166619-1-yung-chuan.liao@linux.intel.com>
 <20261214134944.166619-6-yung-chuan.liao@linux.intel.com>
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
Date: Mon, 14 Dec 2026 14:06:38 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] soundwire: default_col not restored on _sdw_prepare_stream()
  rollback
- [Medium] soundwire: stale lane root cause left unfixed in
  _sdw_deprepare_stream()
- [Medium] soundwire: incomplete state rollback in _sdw_prepare_stream()
- [Low] soundwire: missing Fixes tag for 48949722ced4 multi-link
  rollback bug
--

commit 365a31b3cae81c7c4a3b5e9dbd017b957fce5505
Author: David Lin <david.lin@intel.com>

> soundwire: stream: Fix bandwidth leak in multi-link aggregation failure
>
> When preparing a multi-link aggregation stream, a failure on a subsequent
> link during _sdw_prepare_stream() causes the stream preparation to fail.
> However, the bandwidth allocated on the preceding successful links is nev=
er
> released, causing a cumulative bandwidth leak.
>
> Fix this by saving a snapshot of each bus's parameters before making any
> modifications. In case of failure, we iterate through the stream's master
> list and restore each bus to its original parameter state, ensuring an
> atomic rollback and preventing any bandwidth leaks.
>
> The lane assignments are stored in the port runtimes rather than in
> bus->params, so they are not restored with the snapshot. Reset the lanes =
of
> the stream to 0 during the rollback so that they match the restored
> lane_used_bandwidth. Otherwise, the stale lanes would be used by the port
> computation of other streams on the same bus. Skip this when the paramete=
rs
> were not updated, as the lanes are still valid in that case.
>
> A previous prepare can also leave a stale lane behind, because
> _sdw_deprepare_stream() resets p_rt->lane only when the lane's used
> bandwidth drops to zero. Reset the lanes of the stream being prepared in
> sdw_compute_bus_params() when no multi-lane is selected.
>
> Keep curr_bank and next_bank when restoring the snapshot. The failure may
> happen after the register bank has already been switched, and restoring t=
he
> old values would make them differ from the hardware.
>
> Fixes: 7a30292ffa2a ("soundwire: generic_bandwidth_allocation: select dat=
a lane")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Lin <david.lin@intel.com>
> Co-developed-by: Bard Liao <yung-chuan.liao@linux.intel.com>
> Signed-off-by: Bard Liao <yung-chuan.liao@linux.intel.com>
> Reviewed-by: P=C3=A9ter Ujfalusi <peter.ujfalusi@linux.intel.com>

[Severity: Low]
Commit 7a30292ffa2a ("soundwire: generic_bandwidth_allocation: select data
lane") covers the multi-lane clearing, but the cumulative multi-link
bandwidth leak in _sdw_prepare_stream() predates it and affects older stable
trees.  Should this also include:

  Fixes: 48949722ced4 ("soundwire: Handle multiple master instances in a st=
ream")

Preserving curr_bank and next_bank on port-prepare failure also addresses
rollback after do_bank_switch(), introduced by dba7d9dbfdc4 ("soundwire:
stream: restore params when prepare ports fail").

[ ... ]

> diff --git a/drivers/soundwire/generic_bandwidth_allocation.c b/drivers/s=
oundwire/generic_bandwidth_allocation.c
> index 9bacde2c67a11..214a1be6c33e0 100644
> --- a/drivers/soundwire/generic_bandwidth_allocation.c
> +++ b/drivers/soundwire/generic_bandwidth_allocation.c
> @@ -656,6 +656,20 @@ static int sdw_compute_bus_params(struct sdw_bus *bu=
s,
>  		list_for_each_entry(m_p_rt, &m_rt->port_list, port_node) {
>  			m_p_rt->lane =3D m_lane;
>  		}
> +	} else if (prepare) {
> +		/* Clear stale lane assignments when preparing on lane 0. */
> +		list_for_each_entry(m_rt, &bus->m_rt_list, bus_node) {
> +			if (m_rt->stream !=3D stream)
> +				continue;
> +
> +			list_for_each_entry(m_p_rt, &m_rt->port_list, port_node)
> +				m_p_rt->lane =3D 0;
> +
> +			list_for_each_entry(s_rt, &m_rt->slave_rt_list, m_rt_node)
> +				list_for_each_entry(s_p_rt, &s_rt->port_list, port_node)
> +					s_p_rt->lane =3D 0;
> +			break;
> +		}
>  	}

[Severity: Medium]
Can clearing stale lanes only here still let a deprepared stream corrupt
another active stream's port block offsets?

If S1 and S2 share a non-zero lane and S1 is deprepared,
_sdw_deprepare_stream() leaves S1's master and slave p_rt->lane non-zero
because S2 keeps lane_used_bandwidth non-zero.  If S1 is then reconfigured
via sdw_stream_add_slave() (setting state back to SDW_STREAM_CONFIGURED
without clearing lane) and a third stream S3 prepares before S1 does,
_sdw_compute_port_params() includes S1's stale lane and advances port_bo by
S1's unallocated channels, shifting S2 outside its allocated H-window.

Unconditionally resetting both master and slave p_rt->lane to 0 in
_sdw_deprepare_stream() when subtracting the stream's lane bandwidth would
close this window directly.

> diff --git a/drivers/soundwire/stream.c b/drivers/soundwire/stream.c
> index a02fd71719e01..ae46f32fccf57 100644
> --- a/drivers/soundwire/stream.c
> +++ b/drivers/soundwire/stream.c
> @@ -1497,21 +1497,26 @@ static int _sdw_prepare_stream(struct sdw_stream_=
runtime *stream,
>  			       bool update_params)
>  {
>  	struct sdw_master_runtime *m_rt;
> +	struct sdw_slave_runtime *s_rt;
> +	struct sdw_port_runtime *p_rt;
>  	struct sdw_bus *bus;
>  	struct sdw_master_prop *prop;
> -	struct sdw_bus_params params;
>  	int ret;
> =20
> +	/* Pre-pass: snapshot original bus parameters for all masters */
> +	list_for_each_entry(m_rt, &stream->master_list, stream_node)
> +		m_rt->params_backup =3D m_rt->bus->params;

[Severity: Medium]
Should this snapshot also save and restore bus->prop.default_col?

sdw_compute_bus_params() overwrites mstr_prop->default_col before
sdw_select_row_col() succeeds and before subsequent links are prepared.  If
an earlier link scales up curr_dr_freq (raising default_col) and a later li=
nk
fails, restore_params reverts bus->params while leaving the larger
default_col behind.

On the next prepare on that bus, the clock-selection loop in
sdw_compute_bus_params() tests curr_dr_freq * (default_col - 1) >=3D bandwi=
dth
* default_col, breaks prematurely at an insufficient clock rate, and fails
sdw_select_row_col() with -EINVAL.  If sdw_select_row_col() fails after
writing default_col of 0 or 1, future clock selection stays broken as well.

[ ... ]

> @@ -1562,7 +1567,34 @@ static int _sdw_prepare_stream(struct sdw_stream_r=
untime *stream,
>  	return ret;
> =20
>  restore_params:
> -	memcpy(&bus->params, &params, sizeof(params));
> +	/*
> +	 * Revert all managers to their snapshotted original parameters.
> +	 * Any manager that was not modified will safely revert to its own orig=
inal state.
> +	 */
> +	list_for_each_entry(m_rt, &stream->master_list, stream_node) {
> +		enum sdw_reg_bank curr_bank =3D m_rt->bus->params.curr_bank;
> +		enum sdw_reg_bank next_bank =3D m_rt->bus->params.next_bank;
> +
> +		m_rt->bus->params =3D m_rt->params_backup;
> +		/* The hardware bank may already have been switched */
> +		m_rt->bus->params.curr_bank =3D curr_bank;
> +		m_rt->bus->params.next_bank =3D next_bank;

[Severity: Medium]
Does reverting only bus->params and the failed stream's lanes leave other
active streams' port parameters and codec bus_config state out of sync on
earlier links?

When a later link fails after bus->compute_params() and sdw_program_params()
have run on an earlier link, _sdw_compute_port_params() has already
overwritten p_rt->transport_params and p_rt->port_params in place for all
active streams on that bus, and sdw_notify_config() has already notified
codec drivers (such as rt711_bus_config() and cs42l42_sdw_bus_config()) of
the new bus->params.

Because _sdw_enable_stream(), _sdw_disable_stream(), and
_sdw_prepare_stream() with update_params false call sdw_program_params()
without recomputing, the next transition on an existing stream programs tho=
se
un-reverted transport parameters alongside the restored bus->params,
corrupting active audio.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214134944.1666=
19-1-yung-chuan.liao@linux.intel.com?part=3D5
