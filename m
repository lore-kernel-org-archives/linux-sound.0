Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074897;
	b=J7vf9w8MeaBfj4IC+5G3CbzP6ghDuLM9m25l1d3TWFcFuyoG3h1RvgJjYQHbQ5WBevsI
	 iSeZTlbAyzlKkeUoyfwphUOqUXDYEp+cfoteph9YzFOKq2LcCvul2fFFpmgD4rK+CljDz
	 HRFGjD9PpZVCcL165kO9B14g9ZDozZc96/kgz83D7Ak7IsrSA12Fy1MQvM/DZYELEqQWR
	 xsdtTv9rBXEcUpM8cgbWy99YAt055Gb2+FkHZg2wc/UB3c1HdqhOKI/YyeadPsQp3dLzy
	 vgBREaTOdxI0cU5z0GEKXDrYt/eE2jNXYJqYRIqwXf3MKSAlcQ2wEMyG5clV3FEqbYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074897;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=kZQZcBXB7Lnc/QLfPc7NJNXDFYE1rN910XUFD2pH7n0=;
	b=xXX8TlQDGrMPQ8t7lGzCMxdHhrWBSrEJqGwD6b7JULneCJQuO2JJVVdhuyqCIwS+aXGm
	 fM5bjJ219VorTPtQihuqjNVoTua+fGyatqr82XGCTz6M8EF81MNI7a4zUNVEb5ryjsTAE
	 D841WJJop5rO20WDJt3cpfwMnIXYFwFpM9GH+HK3NmNEQU8zTAUNiELBB/U4DFMhLb37F
	 e5hCMQo5zLP0D3ZNUlGltux9b2mooAEo5gzWhlQSljeNewDeWpQAfkpD53Egeo5yaiWdJ
	 N7T/78NgiDESbBLmntzge7nqpPBdn9NTKXYPzyNSqSHscQeZ6KXXE80jhO8BnMegaFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oag8FJb4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C588E606A31A;
	Mon, 30 Nov 2026 21:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oag8FJb4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB0191F000C1;
	Mon, 30 Nov 2026 21:41:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796074896;
	bh=kZQZcBXB7Lnc/QLfPc7NJNXDFYE1rN910XUFD2pH7n0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Oag8FJb4vk+RVcuE+FhilzJF+1JNOxVWfyu+nZazkmlqBm5rL4a7MbbdG9WbHgKwx
	 Li+keaRxhKl5pATRpCq341m2ROh7/PptFnceviq34ceN1EGEcRzIjYbT85UNMs9wqd
	 eeJI4fjgEY3j5Zf/3CWm7puxKd9XBXv1wBcJ80/ki/j00NiZ79JGqHi3w1YI8ohw8A
	 vFO756yFMln/5TNg5CaH6jD5a7HEMvZYNrpzJPv0J5Sy2viZaxJR5IADrhB1ou1sqO
	 KthbkT7SCgTc7bGhMlipbChrYCf707xh2D1/SgRacrmWzvyrfF1NWh3z3Vc1uNEBAC
	 ngwoeMIbmILkg==
Message-ID: <sashiko-outbox-242030@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/24] ASoC: qcom: audioreach: add control link
 support to graphs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261130212258.7376-10-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261130212258.7376-10-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 21:41:36 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ASoC: qcom: audioreach: control link stride and param_size
  mismatch
- [Medium] ASoC: qcom: audioreach: underflow and infinite loop in
  audioreach_parse_cl_tokens()
- [Medium] ASoC: qcom: audioreach: control link leak on widget load
  failure
--

commit 79d56824195656faded237187b75357136cd2fac
Author: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

ASoC: qcom: audioreach: add control link support to graphs

This commit parses control link tokens from the topology into a
per-subgraph list and appends deduplicated control link configurations to
the APM_CMD_GRAPH_OPEN command packet.

> diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/aud=
ioreach.c
> index aa1f4e2967647..afa8e0159570e 100644
> --- a/sound/soc/qcom/qdsp6/audioreach.c
> +++ b/sound/soc/qcom/qdsp6/audioreach.c
> @@ -109,6 +109,26 @@ struct apm_mod_conn_list_params {
> =20
>  #define APM_MOD_CONN_PSIZE(p, n) ALIGN(struct_size(p, conn_obj, n), 8)
> =20
> +/* Control Links */
> +struct apm_control_link_obj {
> +	u32 peer1_mod_inst_id;
> +	u32 peer1_mod_port_id;
> +	u32 peer2_mod_inst_id;
> +	u32 peer2_mod_port_id;
> +	u32 num_props;
> +	struct apm_prop_data intent_data;
> +	u32 num_intents;
> +	u32 intent_id_list[MAX_INTENTS];
> +} __packed;

[ ... ]

> @@ -442,6 +465,47 @@ static void audioreach_populate_graph(struct q6apm *=
apm,
> =20
>  		apm_populate_sub_graph_config(sg_cfg, sg);
> =20
> +		list_for_each_entry(clink, &sg->control_link_list, node) {
> +			bool dup =3D false;
> +			int k;
> +
> +			/* Both subgraphs usually declare the link, send it once */
> +			for (k =3D 0; k < nlink; k++) {
> +				struct apm_control_link_obj *o =3D &cl_data->link_obj[k];
> +
> +				if ((o->peer1_mod_inst_id =3D=3D clink->peer1_mod_inst_id &&
> +				     o->peer2_mod_inst_id =3D=3D clink->peer2_mod_inst_id) ||
> +				    (o->peer1_mod_inst_id =3D=3D clink->peer2_mod_inst_id &&
> +				     o->peer2_mod_inst_id =3D=3D clink->peer1_mod_inst_id)) {
> +					dup =3D true;
> +					break;
> +				}
> +			}
> +			if (dup)
> +				continue;
> +
> +			clink_obj =3D &cl_data->link_obj[nlink++];
> +			clink_obj->peer1_mod_inst_id =3D clink->peer1_mod_inst_id;
> +			clink_obj->peer1_mod_port_id =3D clink->peer1_mod_port_id;
> +			clink_obj->peer2_mod_inst_id =3D clink->peer2_mod_inst_id;
> +			clink_obj->peer2_mod_port_id =3D clink->peer2_mod_port_id;
> +			clink_obj->intent_data.prop_id =3D APM_MODULE_PROP_ID_CTRL_LINK_INTEN=
T_LIST;
> +			clink_obj->num_props =3D 1;
> +			clink_obj->num_intents =3D 0;
> +
> +			/* Pack the intents that are set into a dense list */
> +			for (j =3D 0; j < MAX_INTENTS; j++) {
> +				if (clink->intent[j])
> +					clink_obj->intent_id_list[clink_obj->num_intents++] =3D
> +						clink->intent[j];
> +			}
> +
> +			/* The list length itself is part of the property payload */
> +			clink_obj->intent_data.prop_size =3D
> +				sizeof(clink_obj->num_intents) +
> +				clink_obj->num_intents * sizeof(clink_obj->intent_id_list[0]);
> +		}

[ ... ]

> +	/* The dedupe above may have packed fewer links */
> +	cl_data->num_ctrl_link_cfg =3D nlink;
>  }

[Severity: High]
Does indexing cl_data->link_obj[nlink++] at a fixed MAX_INTENTS stride
misalign subsequent control link entries and leave
cl_data->param_data.param_size mismatched?

struct apm_control_link_obj embeds u32 intent_id_list[MAX_INTENTS], giving
each link_obj[] element a constant 48-byte stride, whereas
intent_data.prop_size is computed from the packed clink_obj->num_intents
count.  When a link defines fewer than MAX_INTENTS intents and multiple
links are present, the DSP advances past intent_data by prop_size bytes
and reads the trailing zero-padded intent_id_list[] slots as the header of
the next control link, causing GRAPH_OPEN to be rejected.

In addition, audioreach_alloc_graph_pkt() sets param_data->param_size from
the pre-deduplication num_control_links count and fixed MAX_INTENTS size,
and audioreach_populate_graph() updates cl_data->num_ctrl_link_cfg =3D nlink
without updating cl_data->param_data.param_size.

> diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topol=
ogy.c
> index aa2ab2b058d0f..5dd7f2c51d5cf 100644
> --- a/sound/soc/qcom/qdsp6/topology.c
> +++ b/sound/soc/qcom/qdsp6/topology.c

[ ... ]

> @@ -348,6 +394,85 @@ audioreach_get_module_priv_data(const struct snd_soc=
_tplg_private *private)
>  	return NULL;
>  }
> =20
> +static void audioreach_parse_control_link_tokens(struct q6apm *apm,
> +						 struct audioreach_control_link *link,
> +						 const struct snd_soc_tplg_vendor_array *cl_array)
> +{
> +	const struct snd_soc_tplg_vendor_value_elem *cl_elem =3D cl_array->valu=
e;
> +	int tkn_count =3D 0;
> +
> +	while (tkn_count <=3D (le32_to_cpu(cl_array->num_elems) - 1)) {
> +		switch (le32_to_cpu(cl_elem->token)) {

[ ... ]

> +static void audioreach_parse_cl_tokens(struct q6apm *apm, struct audiore=
ach_sub_graph *sg,
> +				       const struct snd_soc_tplg_private *private)
> +{
> +	const struct snd_soc_tplg_vendor_value_elem *cl_elem;
> +	const struct snd_soc_tplg_vendor_array *cl_array;
> +	struct audioreach_control_link *link;
> +	int link_id, tkn_count, sz;
> +	bool found =3D false;
> +
> +	for (sz =3D 0; sz < le32_to_cpu(private->size);) {
> +		cl_array =3D (struct snd_soc_tplg_vendor_array *)((u8 *)private->array=
 + sz);
> +		cl_elem =3D cl_array->value;
> +		sz =3D sz + le32_to_cpu(cl_array->size);
> +		tkn_count =3D 0;
> +
> +		/* Module config blobs are not token tuples, stop here */
> +		if (le32_to_cpu(cl_array->type) =3D=3D SND_SOC_AR_TPLG_MODULE_CFG_TYPE)
> +			break;
> +
> +		while (tkn_count <=3D (le32_to_cpu(cl_array->num_elems) - 1)) {
> +			if (le32_to_cpu(cl_elem->token) =3D=3D AR_TKN_U32_CONTROL_LINK_IID) {
> +				link_id =3D le32_to_cpu(cl_elem->value);
> +				link =3D audioreach_tplg_alloc_control_link(apm, sg, link_id, &found=
);
> +				/* Skip on error or already parsed control link data */
> +				if (!IS_ERR(link) && !found)
> +					audioreach_parse_control_link_tokens(apm, link, cl_array);
> +			}
> +			tkn_count++;
> +			cl_elem++;
> +		}
> +	}
> +}

[Severity: Medium]
Can audioreach_parse_cl_tokens() underflow when cl_array->num_elems is 0
or spin forever when cl_array->size is 0?

le32_to_cpu(cl_array->num_elems) returns an unsigned 32-bit integer, so
when num_elems is 0, subtracting 1 wraps to U32_MAX and both while loops
read past the end of the topology buffer.  Also, unlike
audioreach_get_module_priv_data(), the outer loop does not check for a
zero cl_array->size before advancing sz, so a zero-sized vendor array will
loop indefinitely.  Finally, if audioreach_tplg_alloc_control_link()
returns an ERR_PTR, the error is silently dropped instead of being
propagated to audioreach_widget_load_module_common().

> @@ -617,6 +742,8 @@ static int audioreach_widget_load_module_common(struc=
t snd_soc_component *compon
>  	if (IS_ERR(sg))
>  		return PTR_ERR(sg);
> =20
> +	audioreach_parse_cl_tokens(apm, sg, &tplg_w->priv);
> +
>  	cont =3D audioreach_parse_cont_tokens(apm, sg, &tplg_w->priv);
>  	if (IS_ERR(cont))
>  		return PTR_ERR(cont);

[Severity: Medium]
If audioreach_parse_cont_tokens(), audioreach_parse_common_tokens() or
audioreach_get_module_priv_data() fails after audioreach_parse_cl_tokens()
has allocated a control link, does this leak the link and its entry in
apm->control_links_idr?

audioreach_widget_load_module_common() returns before setting
dobj->private =3D mod, so audioreach_widget_unload() bails out at if (!mod)
return 0; without freeing sg->control_link_list or removing link->id from
apm->control_links_idr, which also blocks later topology reloads using the
same control link ID.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130212258.7376=
-1-srinivas.kandagatla@oss.qualcomm.com?part=3D9
