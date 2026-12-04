Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416209;
	b=o7wmzbJqS4XXCaeE8qWRuHSfSNwlOBPiUi0AHS3364NA+/W3+ACNhRp0LUw69CA2EXNJ
	 x0PRtx8N7mK5baFDZHKQPtvFNNmQ9Ih2CjSAuHcCfJ3qx3OrFNr9I+fNBqm3lwrFpln5C
	 7yi6+9s/Q0uZexBX+TlSz9dwiYgC/Lb/vCOqNgt+c1zZp9G1gC6dyPASKhlu51GfdbVWx
	 t85MSAKHa0SBQqgL8HZN26YRHQBfLnRhrTmIEz9sIjESrh45dT0yn2veBi7q2ubRdRubK
	 YgwA3xhkNSucKu5KQIjAeFXKRMEV+8P/jBJr+iehctjxeYx8N+EU253o+CgIPSg9x7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416209;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PFBybUwSR1W5oF9R2VOVDduWvUwqwqGfaj6/neqQWVw=;
	b=YWAzqeJ1A1sgBDNSTGFku2U7+Ybe7S6DBBQxnsaqM6yeG7oOmDEVr39tAH6W6eobl8QZ
	 fEqKINoE0GuNSItgCJYmFm2fkD5GX2qexDRWqQ7kNwRjHHOx1XNG5sK1ApBasyKGVvaap
	 Z0dH21npwZASc6twegfdLvLHOCLqDJ/y4g348V3KjthshBPJ+VncQHnlVIkCNV8bwHYBW
	 1OfMnAZMs5Qhk6M/PkzSeXEIbp8n032451jHT0qT8xL2KfukyeqTFmXCP7l0CPP+YXIME
	 tkST162hOpxQZcEoKWfLUADtslhfPMAAsic1xvBS0fBQfYG21OSG75Pg/hgLdSAVPog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=elh9QN16;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15978606A334
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 20:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=elh9QN16
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6C6F1F00A21
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 20:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796416208;
	bh=PFBybUwSR1W5oF9R2VOVDduWvUwqwqGfaj6/neqQWVw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=elh9QN16pcjlqb8hiU+o4IwsBiYcLCok3HCgUEYDwnFIObW7iHPcyESu93LUI8IgU
	 sgKTJ25pMoxeup8e462P7TGRBy8sdPXZ18x3UkcZPtYc5lpwfETiE1sAviNZiHdoAZ
	 5wbg05JXpZiD17KTbVYnlJ8HiOc18mEghQaUG4Ucyq5F2/omLHUWiIiLOKi8Q46LKB
	 gE03cEmmgQ4W3d61AxBs/XRg7nEnuKXW342gue9iIaYpfCngzYztAPeIAWatAAl8cn
	 RL3BT6Vp6hW/uXbGXQcOvWPeu/V+5E3DLBCV9NU/K5QNwzc47/CeWZK8q59WbRUb8V
	 ipC/SeInWhNXQ==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3afeb9b16e8so12120101fa.0
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 12:30:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHD0NmDQGamnaznTWDMK8Qg53RbxDX1XYVizXr9OC3fFeTjtt2v8buu9BAOCq2sMf4ic5B3YZkOig==@vger.kernel.org
X-Gm-Message-State: APuU4Z+heqNa9sO9933oxkNdUStW4OyVw3WpWXSA/AvAXprMfI7uARev
	oVvJLpGFqE8KgzIvb/f+UrCjMUwU41gAn/ShIMC515b0Hh8cXHgDrH3QlbLxNqcK4T2oPj0Ci6I
	ztIqyoYXHN4rn9U58oFuThPAWGAdwUR8=
X-Received: by 2002:a05:6512:3d9f:b0:5bf:d959:6ee9 with SMTP id
 2adb3069b0e04-5c386199d18mr803852e87.35.1796416207343; Fri, 04 Dec 2026
 12:30:07 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203195529.3063246-1-lee@kernel.org> <20261203195529.3063246-3-lee@kernel.org>
In-Reply-To: <20261203195529.3063246-3-lee@kernel.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 21:29:54 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0iaHrKsFO5PfMuL5jH=qQNmvd2o-OM38aGz_DYSfYTpAA@mail.gmail.com>
X-Gm-Features: Aa3M54q_Zacgmpwefbm1xLMQYtIX5uxsr2fo7zTCgfKyP6dMge_PpUTQjLXWfG4
Message-ID: <CAJZ5v0iaHrKsFO5PfMuL5jH=qQNmvd2o-OM38aGz_DYSfYTpAA@mail.gmail.com>
Subject: Re: [PATCH 02/10] thermal: intel: hfi: Publish hfi_instance only
 after successful initialisation
To: Lee Jones <lee@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, Jez Ng <jez@sfcompute.com>, 
	Aubrey Li <aubrey.li@linux.intel.com>, 
	Ricardo Neri <ricardo.neri-calderon@linux.intel.com>, Len Brown <len.brown@intel.com>, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 8:55=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> intel_hfi_online() stores hfi_instance in per-CPU hfi_cpu_info before
> allocating hw_table and local_table, and fails to clear
> hfi_instance->hw_table after free_pages_exact() when local_table
> allocation fails.  Because the thermal LVT is still unmasked,
> intel_hfi_process_event() and hfi_syscore_resume() can then dereference
> NULL or freed pointers.
>
> Defer publishing info->hfi_instance until the instance has been fully
> initialised, clear hfi_instance->hw_table after freeing it on error,
> and check hfi_instance for NULL in hfi_syscore_resume().
>
> Fixes: 2d74e6319abe ("thermal: intel: hfi: Handle CPU hotplug events")
> Closes: https://sashiko.dev/#/bug/linux-02550489-11c2-419c-9a5f-9dfad590b=
556
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Sashiko complains about this one:

https://sashiko.dev/#/patchset/20261203195529.3063246-1-lee%40kernel.org

and legitimately so AFAICS.

> ---
>  drivers/thermal/intel/intel_hfi.c | 10 ++++------
>  1 file changed, 4 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/thermal/intel/intel_hfi.c b/drivers/thermal/intel/in=
tel_hfi.c
> index 19355679c1df..79d06b510fdc 100644
> --- a/drivers/thermal/intel/intel_hfi.c
> +++ b/drivers/thermal/intel/intel_hfi.c
> @@ -435,10 +435,7 @@ void intel_hfi_online(unsigned int cpu)
>         if (!hfi_instances)
>                 return;
>
> -       /*
> -        * Link @cpu to the HFI instance of its package. It does not
> -        * matter whether the instance has been initialized.
> -        */
> +       /* Find the HFI instance of @cpu's package. */
>         info =3D &per_cpu(hfi_cpu_info, cpu);
>         pkg_id =3D topology_logical_package_id(cpu);
>         hfi_instance =3D info->hfi_instance;
> @@ -447,7 +444,6 @@ void intel_hfi_online(unsigned int cpu)
>                         return;
>
>                 hfi_instance =3D &hfi_instances[pkg_id];
> -               info->hfi_instance =3D hfi_instance;
>         }
>
>         init_hfi_cpu_index(info);
> @@ -491,6 +487,7 @@ void intel_hfi_online(unsigned int cpu)
>         raw_spin_lock_init(&hfi_instance->event_lock);
>
>  enable:
> +       info->hfi_instance =3D hfi_instance;
>         cpumask_set_cpu(cpu, hfi_instance->cpus);
>
>         /*
> @@ -510,6 +507,7 @@ void intel_hfi_online(unsigned int cpu)
>  free_hw_table:
>         free_pages_exact(hfi_instance->hw_table,
>                          hfi_features.nr_table_pages << PAGE_SHIFT);
> +       hfi_instance->hw_table =3D NULL;
>         goto unlock;
>  }
>
> @@ -621,7 +619,7 @@ static void hfi_syscore_resume(void *data)
>         struct hfi_instance *hfi_instance =3D info->hfi_instance;
>
>         /* No locking needed. There is no concurrency with CPU online. */
> -       if (hfi_clients_nr > 0)
> +       if (hfi_instance && hfi_clients_nr > 0)
>                 hfi_enable_instance(hfi_instance);
>  }
>
> --
> 2.56.1.911.g883d8bcb20-goog
>
