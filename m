Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539369;
	b=pL3vxItuhLdGxLo9K0I+Xp0q9DaLUAuxLUekqRQpMDppCP0fXIc1NAdus2jjXPTodz/s
	 F8v1plnO4dKtL7bsYv4FrwPQ+FIbkvmtpBeIvl5wi3sX6EgF02m+Q/1UrzV2/xnAy/HQW
	 EsatBnOZntavcUuR8DtIggBk2EQYVpIuu16Yv0CWR9GFdMeYTcUxQNFoL/DFKb5zR2ZMc
	 RFqWSG7JHpP21P6UrYirrb5aVolC6B2ZM0DaWMzkS0kPkUIv3QQlXvmC7RusfGjPHsFBK
	 NzGz+uFzeIRB07nhwItTK6zttqc7OtTFlZnekIy3iPoWhqiedBbJzIwru4KyEE+J3vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539369;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=S7thq9Jqaa0esZw7b6gy24qE4Sp1nb1/1I34/d6K8Lw=;
	b=lb8Pbnmdd5Y5Keu4egVAVcSjiwmt2La5jqP4a71gdFLLQoA28vWoD9GE5AxiqLWxTmQk
	 Uc01/X0tYzyxm27EHpazDSyf04GRGu/75FDPtNDJJBdxRkaa8dzWleKuI3wesj+pYUS0C
	 GB1HkMogTlM47zC2yxAwqvAgkcvYVMOBpPmDEenCVttqg0E/0gJoHGHZBI35fO928/YHC
	 8ccBsY6+7rgfNig1U68qFMybraqxVOf4zVtT/wT6j8LXqrhqk2y3OpafdojoLK7mvaU84
	 RByFjfDK0hox95GgmJQ6MztddwtsWM9EYHe96v0ua394TD8rK42qRnYlbJ0N8bXosVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1eJbVOo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD59606A32D
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 20:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1eJbVOo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0391C1F00ACA
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 20:29:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539369;
	bh=S7thq9Jqaa0esZw7b6gy24qE4Sp1nb1/1I34/d6K8Lw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=g1eJbVOoje+sXWRvjbi7+AEcimMNv1za6fVvIMNfog/wJp1OMWJCU56uhody7PcdP
	 pWDM9ectXjLfkSkJlee1MdyVF78v31afWyn1umVkC1P5a8dKXd0a7ZestjoRxNkOR7
	 EZqETBvDjbLhGVHHvo4e2+QqUC5RnlBLzpsX24L5k7j0ej4yGYWDXH4jCP2dWLF2sI
	 WQnhJntkwxjMUaRRTqNjX6J7Auo6bzsNcr9Z/rhxynGNP0uIPVaHco9WsZNoTRT9GC
	 Q9Fvq1OeP2MAWxz4zJlDO65bU1LG36aH4lH03uP5J4gn91NqQSuQRaamcqjIo7vbxk
	 K1RMW7bgXboSA==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso698942e87.3
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 12:29:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHAwa85m53BH8LpSse0TzveMZ6e5DrLRQCghwsE/mrbYaJi+pt9S7SzzTbQ1p2lXQ+D5ENNy7QZbw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGVbYM8UfcU2UbVcZqU2z43f3rdI68uBDqA3dz8lgNimPqXHITx
	QU6St9VJH/mN0DFcEhrO94yS4fGM1g1Uo/3/1CB8d5xWLkY0+BFq8qxogqziVrIdoXZHDJXw5YF
	HJsXXlh2a/qWV4VK9ZjMXPfz/at+hlwE=
X-Received: by 2002:ac2:51cd:0:b0:5c3:9d54:65a9 with SMTP id
 2adb3069b0e04-5c55aee92camr906206e87.13.1797539367372; Thu, 17 Dec 2026
 12:29:27 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215150529.304774-1-lukasz.luba@arm.com> <20261215150529.304774-3-lukasz.luba@arm.com>
In-Reply-To: <20261215150529.304774-3-lukasz.luba@arm.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Thu, 17 Dec 2026 21:29:14 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0ifZXCZZ3KkHZYtW=uP_x8=kGCZ6iMySnOy9ZQhsQTYOg@mail.gmail.com>
X-Gm-Features: Aa3M54oRBsHabtgxaQIIWKZcRDmCAx4qr8CmKmZrJH9Ze3jmOWa83GzRPLxWd7E
Message-ID: <CAJZ5v0ifZXCZZ3KkHZYtW=uP_x8=kGCZ6iMySnOy9ZQhsQTYOg@mail.gmail.com>
Subject: Re: [PATCH 2/2] Documentation: EM: Explain how EAS estimates energy
To: Lukasz Luba <lukasz.luba@arm.com>
Cc: rafael@kernel.org, mingo@redhat.com, peterz@infradead.org, 
	juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:05=E2=80=AFPM Lukasz Luba <lukasz.luba@arm.com> w=
rote:
>
> Placing a task on one CPU can change the performance state of all
> CPUs in its performance domain. This is why Energy Aware Scheduling
> (EAS) uses the maximum CPU utilization to select a state and the
> aggregate utilization to estimate the energy of the domain.
>
> Move the derivation from em_cpu_energy() to the Energy Model (EM)
> documentation. Explain how the EM computes the cost of a performance
> state, including the scaling used for integer division, and how an
> artificial EM can supply the cost directly.
>
> Refer to the derivation from struct em_perf_state and clarify that
> EAS uses one table per domain when comparing placements, even though
> the EM can replace the table at runtime.
>
> No functional change.
>
> Signed-off-by: Lukasz Luba <lukasz.luba@arm.com>

LGTM

Acked-by: Rafael J. Wysocki (Intel) <rafael@kernel.org>

> ---
>  Documentation/power/energy-model.rst | 53 ++++++++++++++++++++++++++--
>  include/linux/energy_model.h         | 45 ++---------------------
>  2 files changed, 52 insertions(+), 46 deletions(-)
>
> diff --git a/Documentation/power/energy-model.rst b/Documentation/power/e=
nergy-model.rst
> index 0d4644d72767..11d74878179c 100644
> --- a/Documentation/power/energy-model.rst
> +++ b/Documentation/power/energy-model.rst
> @@ -97,6 +97,52 @@ is an exponential curve) can be changed according e.g.=
 to the workload
>  or system property.
>
>
> +1.1 How EAS estimates energy
> +^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> +
> +Energy Aware Scheduling (EAS) estimates the extra energy needed to run a
> +task on a CPU by comparing the energy of its performance domain (PD) wit=
h
> +and without the task. A placement can raise the frequency of every CPU i=
n
> +the PD, changing the cost of work already running on the other CPUs.
> +
> +For each estimate, EAS uses the highest CPU utilization in the PD to sel=
ect
> +a performance state, subject to the applicable performance limits. The E=
M
> +scales CPU capacity linearly with frequency. Let :math:`C_{\max}` be the
> +capacity returned by arch_scale_cpu_capacity() and :math:`f_{\max}` the
> +highest frequency in the EM table. At frequency :math:`f`, the capacity =
is
> +
> +.. math::
> +
> +   C(f) =3D C_{\max} \frac{f}{f_{\max}}.
> +
> +For a CPU with utilization :math:`u_i`, the estimated fraction of time
> +spent running is :math:`u_i / C(f)`. If :math:`P(f)` is the active power=
 of
> +one CPU at that frequency, its average power, ignoring idle power, is
> +
> +.. math::
> +
> +   \overline{P}_i =3D P(f) \frac{u_i}{C(f)}
> +                  =3D \frac{P(f) f_{\max}}{f C_{\max}} u_i.
> +
> +All CPUs in the PD share the same performance state, so the cost per uni=
t
> +of utilization is common to all of them. Summing their contributions giv=
es
> +
> +.. math::
> +
> +   \overline{P}_{\mathrm{PD}} =3D \frac{P(f)}{C(f)}
> +                                \sum_{i \in \mathrm{PD}} u_i.
> +
> +The EM stores :math:`C(f)` in ``ps->performance``. By default, it comput=
es
> +``ps->cost`` as ``(10 * ps->power) / ps->performance``. Multiplying by 1=
0
> +before integer division reduces the loss of precision. An artificial EM
> +can supply the cost directly through ``get_cost()``.
> +
> +For a domain with aggregate utilization ``sum_util``, EAS computes
> +``ps->cost * sum_util``. For costs derived from power, the result is a
> +scaled estimate of average power. Over a common time interval, comparing
> +average power gives the same ordering as comparing energy.
> +
> +
>  2. Core APIs
>  ------------
>
> @@ -190,9 +236,10 @@ pointer as an argument. It depends on the subsystem =
which interface it is
>  going to use, but in case of CPU devices both functions return the same
>  performance domain.
>
> -Subsystems interested in the energy model of a CPU can retrieve it using=
 the
> -em_cpu_get() API. The energy model tables are allocated once upon creati=
on of
> -the performance domains, and kept in memory untouched.
> +The EM can replace a domain's table of performance states at runtime (se=
e
> +Section 2.4). During a placement decision, EAS uses the same table for
> +all estimates in a given domain (see Section 1.1). The selected state ca=
n
> +differ between estimates.
>
>  The energy consumed by a performance domain can be estimated using the
>  em_cpu_energy() API. The estimation is performed assuming that the sched=
util
> diff --git a/include/linux/energy_model.h b/include/linux/energy_model.h
> index e7117b617dac..ff853498aeab 100644
> --- a/include/linux/energy_model.h
> +++ b/include/linux/energy_model.h
> @@ -17,8 +17,8 @@
>   * @frequency: The frequency in KHz, for consistency with CPUFreq
>   * @power:     The power consumed at this level (by 1 CPU or by a regist=
ered
>   *             device). It can be a total power: static and dynamic.
> - * @cost:      The cost coefficient associated with this level, used dur=
ing
> - *             energy calculation. Equal to: 10 * power * max_frequency =
/ frequency
> + * @cost:      Cost per unit of CPU utilization at this performance stat=
e.
> + *             See Documentation/power/energy-model.rst for the derivati=
on.
>   * @flags:     see "em_perf_state flags" description below.
>   */
>  struct em_perf_state {
> @@ -296,47 +296,6 @@ static inline unsigned long em_cpu_energy(struct em_=
perf_domain *pd,
>         i =3D em_pd_get_efficient_state(table, pd, max_util);
>         ps =3D &table[i];
>
> -       /*
> -        * The performance (capacity) of a CPU in the domain at the perfo=
rmance
> -        * state (ps) can be computed as:
> -        *
> -        *                     ps->freq * scale_cpu
> -        *   ps->performance =3D --------------------                  (1=
)
> -        *                         cpu_max_freq
> -        *
> -        * So, ignoring the costs of idle states (which are not available=
 in
> -        * the EM), the energy consumed by this CPU at that performance s=
tate
> -        * is estimated as:
> -        *
> -        *             ps->power * cpu_util
> -        *   cpu_nrg =3D --------------------                          (2=
)
> -        *               ps->performance
> -        *
> -        * since 'cpu_util / ps->performance' represents its percentage o=
f busy
> -        * time.
> -        *
> -        *   NOTE: Although the result of this computation actually is in
> -        *         units of power, it can be manipulated as an energy val=
ue
> -        *         over a scheduling period, since it is assumed to be
> -        *         constant during that interval.
> -        *
> -        * By injecting (1) in (2), 'cpu_nrg' can be re-expressed as a pr=
oduct
> -        * of two terms:
> -        *
> -        *             ps->power * cpu_max_freq
> -        *   cpu_nrg =3D ------------------------ * cpu_util           (3=
)
> -        *               ps->freq * scale_cpu
> -        *
> -        * The first term is static, and is stored in the em_perf_state s=
truct
> -        * as 'ps->cost'.
> -        *
> -        * Since all CPUs of the domain have the same micro-architecture,=
 they
> -        * share the same 'ps->cost', and the same CPU capacity. Hence, t=
he
> -        * total energy of the domain (which is the simple sum of the ene=
rgy of
> -        * all of its CPUs) can be factorized as:
> -        *
> -        *   pd_nrg =3D ps->cost * \Sum cpu_util                       (4=
)
> -        */
>         return ps->cost * sum_util;
>  }
>
> --
> 2.34.1
>
