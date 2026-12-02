Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796243930;
	b=o1koN69/Ge+1ocP+fmQL7nDZOE+VzFd29ZpzN8vZ2RBOkx6PGVZASniscqMWDH4jP15u
	 Gk5OoZhWdUhlt3lMPw8LhHRI/eMicamZZh83FhaPXb96woP50x5Ow4GaYbIkKHGcGqPcq
	 UdOS1nC3lUqI3Vye0rD9KuK2QcwVLJ/k4G8KbTeQ9yeMEhNvYGEYGl1Xzjew7B/BBh9X8
	 hLVOVKrPAq0vU8lGWwG8nlzM6ft3teBT7+beeveTMTmn/PG8haUVtwPNzNGcj/S2d+NCM
	 lzRlGTvMuLhLlzpeLKEiobJvA7vO8+xtvFF5lJpPd0YWIjkcz7Uh634pXRY9JuSJSrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243930;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jtYz3o+TqnrgKW1g7paxfjIA7nM/2rUY0UxUxA7HiuU=;
	b=3SvSGjdTb4zlm6PPfB1nktlKN1vKzdY5MSDFEqQ8Arlv3O/5a4BNCEnQdDkk1ZK7kKRj
	 tcWKIU2tcb7O5FepwFTudpW9JrccZ25zJ30w8XQqmsM5op/9J+DJ5TXYgQVBjcoAX9iYL
	 jYs78S9ITRLJs3GWVAyD1AuOnyEctblW7YimyOaT+X4A749MpCP4hFie3H2DaoH/psRwN
	 TG+VgHgre88AYxWK18POEx2NsJuarQXD5+EuPRtw6GHINe72HxJSpx73q/r1t6twFdqPd
	 8ZG6oH/eWs5Xty2/gtpvo72sW9pPO7ZwGQ27FrW1HWbHG5B60H8v052Mmd8VEeesqoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Qi/ZzP65";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4159B606A32D
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 20:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qi/ZzP65
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0B551F0089C
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 20:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796243929;
	bh=jtYz3o+TqnrgKW1g7paxfjIA7nM/2rUY0UxUxA7HiuU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Qi/ZzP65HHM+pdicHZkYbHl86tKKARnmcngJ5sfh1ScKbgPM4CycS+YEA3EWP5Esz
	 zJWdsZo0oSvTp6DiwdGSwGuqjHtCeI7/a82J3NMwgJxZr483ikr52SQeDhUc0AaaNt
	 WdE206hu9cQ3S2hKXbevYaiq/nZvSPKwaQS5pBxaIiWvc+qpBUY321CLTEz9TQ75lp
	 zO/62d9+WnbLGJf8jjxp2ZHV8Q1ZNP4eKsWeIkwMuDbCXuBvbQbQnmq6qvRLKEQL8j
	 RM5LwjOrpFKta1LElKlc/m9d5zjshgv5pHMkRYr1N9DHRDH9yhxpkWVky3/7Pb57Op
	 JouUB9HqnxQ4A==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so106596531fa.3
        for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 12:38:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFAYM74PUp2+mTWtlc8WZ580tR3OaZXx+PRd9+4EjRSMgX/YMDv0RTnhwCJrQVum7vh3sDOED6YVw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9LP5XmN3OUhHQNfXkk8GqL77WHpR2V4U2PJzLbcF+9pF9B1DMC
	IUPnd6MxJFMrdiCUpvxRQ21pyVqreOcH5d6xMTLPv9bT2FmPGcLrdrvCnU4Ra/jugJm0LOK3jCr
	bM0xxsojxgSRVhvuY3L2fi52JqoF/WV0=
X-Received: by 2002:a05:6512:1048:b0:5c1:4c2e:29aa with SMTP id
 2adb3069b0e04-5c1bc81c37dmr11129250e87.32.1796243928208; Wed, 02 Dec 2026
 12:38:48 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-pm-em-dump-v3-1-c554e4376c98@gentwo.org>
In-Reply-To: <20261127-pm-em-dump-v3-1-c554e4376c98@gentwo.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 2 Dec 2026 21:38:35 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0g8=gdnWewBNtniC+Z4CHq=ToQnTNiu2CjTR3LR5bEy0Q@mail.gmail.com>
X-Gm-Features: Aa3M54oZwQx5U7Iq0_lZYVOiVsG_x76JblXLHyq1d6KYrVsXHN-dMZj3-T1q5us
Message-ID: <CAJZ5v0g8=gdnWewBNtniC+Z4CHq=ToQnTNiu2CjTR3LR5bEy0Q@mail.gmail.com>
Subject: Re: [PATCH v3] PM: EM: Fix netlink performance-domain dump pagination
To: Shubhang Kaushik <sh@gentwo.org>
Cc: Lukasz Luba <lukasz.luba@arm.com>, "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Donald Hunter <donald.hunter@gmail.com>, 
	Changwoo Min <changwoo@igalia.com>, Shubhang Kaushik <shubhangpk@gmail.com>, 
	Christoph Lameter <cl@gentwo.org>, "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 8:06=E2=80=AFPM Shubhang Kaushik <sh@gentwo.org> wr=
ote:
>
> GET_PERF_DOMAINS dumps performance domains through:
>
>   netlink_dump()
>     -> dev_energymodel_nl_get_perf_domains_dumpit()
>       -> for_each_em_perf_domain()
>         -> __em_nl_get_pd_for_dump()
>
> The dump handler rebuilds its local cursor from cb->args[0] on each
> callback. When the response skb fills, it returns -EMSGSIZE and the
> netlink core sends the nonempty skb before retrying the dump. However,
> the updated cursor is not saved in cb->args[0], so the retry restarts at
> domain zero.
>
> For example, if domains 0 and 1 fit in the first skb but domain 2 does
> not, every subsequent callback emits domains 0 and 1 again and never
> progresses beyond domain 2. The handler also advances the cursor before
> encoding the domain and finalizes its partially encoded message on
> failure.
>
> Advance the cursor only after a domain has been encoded successfully,
> cancel incomplete messages, and store the next domain index in
> cb->args[0]. Return the iterator status directly: netlink_dump() already
> continues a dump when -EMSGSIZE is returned with a nonempty skb, while a
> successful final traversal returns zero and completes the dump.
>
> Fixes: 380ff27af25e ("PM: EM: Add dump to get-perf-domains in the EM YNL =
spec")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shubhang Kaushik <sh@gentwo.org>

Applied as 7.5 material, thanks!

> ---
> Testing:
> - Validated dev-energymodel YNL spec and exercised GET_PERF_DOMAINS
>   dumps via tools/net/ynl/pyynl/cli.py on an 80-core Ampere Altra,
>   including registering 4 test performance domains and forcing
>   per-domain -EMSGSIZE splits across multiple netlink_dump() chunks.
>
> Changes in v3:
> - Return the iterator status directly after saving the cursor, avoiding
>   an extra final dump callback after a successful traversal.
>
> Link to v2: https://lore.kernel.org/r/20261125-pm-em-dump-v2-1-a28e132f8b=
0c@gentwo.org
> ---
>  kernel/power/em_netlink.c | 22 ++++++++++++++++------
>  1 file changed, 16 insertions(+), 6 deletions(-)
>
> diff --git a/kernel/power/em_netlink.c b/kernel/power/em_netlink.c
> index 1f68d456a713c08d7a4f690e88c03182f6ee3ef1..077844d3a68220d68d98bd4d2=
7fabf4c5d8aa690 100644
> --- a/kernel/power/em_netlink.c
> +++ b/kernel/power/em_netlink.c
> @@ -80,19 +80,25 @@ static int __em_nl_get_pd_for_dump(struct em_perf_dom=
ain *pd, void *data)
>         void *hdr;
>         int ret;
>
> -       if (ctx->idx++ < ctx->start)
> +       if (ctx->idx < ctx->start) {
> +               ctx->idx++;
>                 return 0;
> +       }
>
>         info =3D genl_info_dump(ctx->cb);
>         hdr =3D genlmsg_iput(ctx->skb, info);
> -       if (!hdr) {
> -               genlmsg_cancel(ctx->skb, hdr);
> +       if (!hdr)
>                 return -EMSGSIZE;
> -       }
>
>         ret =3D __em_nl_get_pd(pd, ctx->skb);
> +       if (ret) {
> +               genlmsg_cancel(ctx->skb, hdr);
> +               return ret;
> +       }
> +
>         genlmsg_end(ctx->skb, hdr);
> -       return ret;
> +       ctx->idx++;
> +       return 0;
>  }
>
>  struct em_nl_doit_ctx {
> @@ -159,6 +165,7 @@ int dev_energymodel_nl_get_perf_domains_doit(struct s=
k_buff *skb,
>  int dev_energymodel_nl_get_perf_domains_dumpit(struct sk_buff *skb,
>                                                 struct netlink_callback *=
cb)
>  {
> +       int ret;
>         struct dump_ctx ctx =3D {
>                 .idx =3D 0,
>                 .start =3D cb->args[0],
> @@ -166,7 +173,10 @@ int dev_energymodel_nl_get_perf_domains_dumpit(struc=
t sk_buff *skb,
>                 .cb =3D cb,
>         };
>
> -       return for_each_em_perf_domain(__em_nl_get_pd_for_dump, &ctx);
> +       ret =3D for_each_em_perf_domain(__em_nl_get_pd_for_dump, &ctx);
> +       cb->args[0] =3D ctx.idx;
> +
> +       return ret;
>  }
>
>  static int __em_nl_get_pd_table_size(const struct em_perf_domain *pd)
>
> ---
> base-commit: 822ba3a89c7896b26e4beb70e2ebffb881924dfe
> change-id: 20261124-pm-em-dump-00f32b88fd6c
>
> Best regards,
> --
> Shubhang Kaushik <sh@gentwo.org>
>
>
