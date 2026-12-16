Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409261;
	b=w3mbkf+VsORIIHemqjaUNMFJfhuyN7rJ+jfRK79t8mo3S1jA+ZMAHAGUGjUkHODNVba+
	 fvaGYdXVbI8dBw7SuhzhmJ0RSzBOqO6lFS3/YQwNcH1qvZ1FSgUfiA3YBWHcHiXJzufJj
	 C2NeH6Z/xqGQWW9yAG+RmlmEadED9aYtLhltIjSEzcuPFW7ynFdNl1RkOV885SuIBCic/
	 rzSJLnC5QgH9J2iVeSLMS9wi7Vqd4+3Meqda33k1fV+peLbFfJS/3Ad+omYnsAb3/7E7f
	 FNGk+9hGU309BNeKLO65D4q0dzUtTcyje7gA0Gli+FXd61B+wpKoJJcdQOo3+eOZg3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409261;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lQFhu8OuODoHwyhE23/5rhULPHx17XGmTBHqVFJ5zEY=;
	b=msLhfl8kdMP+E2dKz6XqYnYWpU0j/BHs5GyHRH2jfveDHlD6SBCwpmjY/cHr/RJOb43q
	 /DL5dD1zU7ZQQ6zPPpKb9dyR71wrP74OtLBwlgUNlIXOOH44OrFQTB2RlAZBdT2yGm6Qy
	 aOiKSa5QdCQMYWc1nfqieQVd8QrymF/Y7rlRVP5h2HGgc7/fl3zgJ8SbozlBSYp74Saby
	 x4Lo6LtTLJc6WsN4Q4zIEOKLmTWSN6VLJEQLba/89hTEbrHlGgm/viG5iBcvaB/ZR73Od
	 duVrkH2P5LWjrTAEtaAdx1phfYEhG7buQJ7hGHIkLI+bll/zoZAO9fjvXuDmC87SLtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGGq1adu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FBB8606A31F;
	Wed, 16 Dec 2026 08:21:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGGq1adu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 153191F00936;
	Wed, 16 Dec 2026 08:21:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409261;
	bh=lQFhu8OuODoHwyhE23/5rhULPHx17XGmTBHqVFJ5zEY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cGGq1aduABOlEATwcnMRNXw30FSyZRUgD0xPEIVAEsNGo4GzB1hmqr21YhGM5Ou65
	 m8XJGxh6ab7lmH8g8+p5jTvCI3cANvLG3S3nLxHhtqQzSKGDkgfk9K+8QyoRl6FPpS
	 TdggvHm5PEcbPsLBQL1+02NuCzfhPbq7K2zinaPVn6FXYz20FOCPAgXWFTiuDGPo0K
	 dO3HScW0FdDfUsf9LjUUdEgqJxZa0BAiNa2YUWZ33g0d4q6WzJmd+LbZzHwApkDW+I
	 LmknrhQCWR23Gy6LR2UOBq0sUXVOp/wH93TUr5xHvo6UB+yeUGbvek/cGk8tmICfaX
	 0nsXE899WWqgg==
Message-ID: <sashiko-outbox-272481@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 10/25] ASoC: qcom: audioreach: add control link
 support to graphs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Srinivas Kandagatla" <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216080323.19893-11-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-11-srinivas.kandagatla@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 08:21:00 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] ASoC: qcom: audioreach: control link packet size mismatch and
  empty CFG TLV
- [Medium] ASoC: qcom: audioreach: global control_links_idr drops shared
  control links
- [Medium] ASoC: qcom: audioreach_parse_cl_tokens() drops errors and
  rescans multi-IID
- [Medium] ASoC: qcom: audioreach: unchecked num_elems OOB read in
  control link parser
- [Medium] ASoC: qcom: audioreach: leak control links on widget load
  error paths
- [Low] ASoC: qcom: audioreach_populate_graph() emits fixed 20-byte
  intent prop_size
--

commit ee45cad61b5104253547773c1129e1df7ec92cbc
Author: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

ASoC: qcom: audioreach: add control link support to graphs

This commit adds topology parsing for control link tokens and appends
control link configuration to the APM_CMD_GRAPH_OPEN packet, deduplicating
links declared by multiple subgraphs.

> diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/aud=
ioreach.c
> index d439e2ba3ae0a..6f3a62fb379f1 100644
> --- a/sound/soc/qcom/qdsp6/audioreach.c
> +++ b/sound/soc/qcom/qdsp6/audioreach.c

[ ... ]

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
> +			/*
> +			 * link_obj[] has a fixed stride (MAX_INTENTS slots
> +			 * reserved per object), so report the full payload so
> +			 * the DSP walks on to the correct next object.
> +			 */
> +			clink_obj->intent_data.prop_size =3D
> +				sizeof(clink_obj->num_intents) +
> +				sizeof(clink_obj->intent_id_list);

[Severity: Low]
Does this always advertise an intent-list property with a fixed 20-byte
prop_size even when fewer than MAX_INTENTS intents are set, or none at all?

When a control link has no intent tokens, num_props is still set to 1 with
num_intents =3D 0 and prop_size =3D 20 instead of omitting the property.  F=
or
one to three intents, prop_size also exceeds sizeof(u32) + num_intents *
sizeof(u32), relying on the DSP accepting oversized property payloads.
Packing link objects with variable byte strides would let prop_size match
the actual intent count and omit the property when num_intents is zero.

[ ... ]

> @@ -461,12 +533,16 @@ static void audioreach_populate_graph(struct q6apm =
*apm,
>  			ncontainer++;
>  		}
>  	}
> +
> +	/* The dedupe above may have packed fewer links */
> +	cl_data->num_ctrl_link_cfg =3D nlink;
>  }
> =20
>  void *audioreach_alloc_graph_pkt(struct q6apm *apm,
>  				 const struct audioreach_graph_info *info)

[ ... ]

>  	num_modules_list =3D num_containers;
>  	sg_sz =3D APM_SUB_GRAPH_PSIZE(sg_params, num_sub_graphs);
>  	cont_sz =3D APM_CONTAINER_PSIZE(cont_params, num_containers);
> +	cl_sz =3D APM_MOD_CTRL_LINK_PSIZE(clink_params, num_control_links);
> =20
>  	ml_sz =3D ALIGN(ml_sz, 8);
> =20
>  	mp_sz =3D APM_MOD_PROP_PSIZE(mprop, num_modules);
>  	mc_sz =3D	APM_MOD_CONN_PSIZE(mcon, num_connections);
> =20
> -	payload_size =3D sg_sz + cont_sz + ml_sz + mp_sz + mc_sz;
> +	payload_size =3D sg_sz + cl_sz + cont_sz + ml_sz + mp_sz + mc_sz;
>  	pkt =3D audioreach_alloc_apm_cmd_pkt(payload_size, APM_CMD_GRAPH_OPEN, =
0);

[ ... ]

> +	/* Control Links */
> +	params.mod_control_links_data =3D p;
> +	param_data =3D &params.mod_control_links_data->param_data;
> +	param_data->module_instance_id =3D APM_MODULE_INSTANCE_ID;
> +	param_data->param_id =3D APM_PARAM_ID_MODULE_CTRL_LINK_CFG;
> +	param_data->param_size =3D cl_sz - APM_MODULE_PARAM_DATA_SIZE;
> +	params.mod_control_links_data->num_ctrl_link_cfg =3D num_control_links;
> +	p +=3D cl_sz;

[Severity: Medium]
Can reducing cl_data->num_ctrl_link_cfg during deduplication leave the
packet length fields inconsistent with the actual link count?

When two subgraphs declare the same link, audioreach_alloc_graph_pkt()
sizes cl_sz, param_data->param_size, cmd_header->payload_size, and
pkt->hdr.pkt_size using the pre-deduplication count, while
audioreach_populate_graph() only updates cl_data->num_ctrl_link_cfg to
nlink.  That leaves 48 bytes of trailing zero padding per dropped
duplicate accounted for in the length headers.

Also, when num_control_links is 0, APM_MOD_CTRL_LINK_PSIZE() still
evaluates to 24 bytes, so every APM_CMD_GRAPH_OPEN packet unconditionally
appends an empty APM_PARAM_ID_MODULE_CTRL_LINK_CFG block.  DSP firmware
that validates param_size strictly or rejects empty control link blocks
will fail graph open.  Counting unique links before allocation and
omitting the block when none exist would avoid both issues.

[ ... ]

> diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topol=
ogy.c
> index aa2ab2b058d0f..3b5485d0f53a2 100644
> --- a/sound/soc/qcom/qdsp6/topology.c
> +++ b/sound/soc/qcom/qdsp6/topology.c

[ ... ]

> +static struct audioreach_control_link *audioreach_tplg_alloc_control_lin=
k(struct q6apm *apm,
> +							    struct audioreach_sub_graph *sg,
> +							    uint32_t control_link_id,
> +							    bool *found)
> +{
> +	struct audioreach_control_link *link;
> +	int ret;
> +
> +	if (!control_link_id)
> +		return ERR_PTR(-EINVAL);
> +
> +	mutex_lock(&apm->lock);
> +	link =3D idr_find(&apm->control_links_idr, control_link_id);
> +	mutex_unlock(&apm->lock);
> +
> +	if (link) {
> +		*found =3D true;
> +		return link;
> +	}

[Severity: Medium]
Will looking up control_link_id in a card-global apm->control_links_idr
drop control links from any second subgraph that reuses the same ID?

When a second subgraph declares a link with an AR_TKN_U32_CONTROL_LINK_IID
already allocated by another subgraph, idr_find() returns the first
subgraph's link with *found =3D true, so the link is never added to the
second subgraph's control_link_list.  Opening a graph that contains only
the second subgraph then omits the control link, and unloading the first
subgraph frees it.

Because link->id is never sent to the DSP and control_links_idr is not
used elsewhere, searching sg->control_link_list directly would scope
deduplication per subgraph and remove the unused global IDR.

[ ... ]

> +		cl_array =3D (struct snd_soc_tplg_vendor_array *)((u8 *)private->array=
 + sz);
> +		array_size =3D le32_to_cpu(cl_array->size);
> +		if (array_size < sizeof(*cl_array) || array_size > remaining)
> +			return;
> +
> +		cl_elem =3D cl_array->value;
> +		sz =3D sz + array_size;
> +		tkn_count =3D 0;
> +
> +		/* Module config blobs are not token tuples, stop here */
> +		if (le32_to_cpu(cl_array->type) =3D=3D SND_SOC_AR_TPLG_MODULE_CFG_TYPE)
> +			break;
> +
> +		while (tkn_count < le32_to_cpu(cl_array->num_elems)) {

[Severity: Medium]
Can an unchecked cl_array->num_elems cause an out-of-bounds read past the
vendor array and firmware buffer here and in
audioreach_parse_control_link_tokens()?

soc_tplg_dapm_widget_elems_load() only checks widget->priv.size against
fw->size, and this loop never verifies that num_elems fits within
(array_size - sizeof(*cl_array)) / sizeof(*cl_elem) before walking
cl_elem++.  Using a signed int for tkn_count can also overflow if
num_elems exceeds INT_MAX.

In addition, cl_array->type is not checked to be a value-tuple type such
as SND_SOC_TPLG_TUPLE_TYPE_WORD before reading cl_array->value, so string
or UUID vendor arrays would be misparsed as 8-byte value tuples.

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
Should audioreach_parse_cl_tokens() propagate errors from
audioreach_tplg_alloc_control_link() instead of returning void and
silently dropping control links?

Unlike the sibling parsers in audioreach_widget_load_module_common(),
-ENOMEM from kzalloc_obj(), -EINVAL for a zero link_id, and
idr_alloc_u32() failures are discarded, allowing topology load to succeed
without the speaker protection control links.

Also, if a single vendor array contains more than one
AR_TKN_U32_CONTROL_LINK_IID token, this loop keeps scanning after calling
audioreach_parse_control_link_tokens(), which walks the entire cl_array
from index 0 and overwrites each link's peer IDs and intents with the
other links' tokens.

[ ... ]

> @@ -617,6 +751,8 @@ static int audioreach_widget_load_module_common(struc=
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
Are control links allocated by audioreach_parse_cl_tokens() leaked if
audioreach_parse_cont_tokens(), audioreach_parse_common_tokens(), or
audioreach_get_module_priv_data() fails?

Those error paths return before dobj->private is assigned, so
audioreach_widget_unload() sees a NULL mod and exits early without
reaching the sg->control_link_list cleanup loop.  Because apm_remove()
never destroys apm->control_links_idr either, both the
audioreach_control_link objects and their IDR entries leak across
topology unload and driver unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216080323.1989=
3-1-srinivas.kandagatla@oss.qualcomm.com?part=3D10
