Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064522;
	b=CWsOSqxMTzinZvtKwXIpVwyICykG4YofcQizaINIZpit1NU5Hsk4tfpVBKMqS/zum6Tq
	 0vhQKxXpwDF7CIhshyrTzs8JQk6vnpgyXV0+oIoD1D9M3O81oECcOzpPbgEJrGMnxy+ql
	 oKh/6bGmhp/OHWOTbBCQpI+u1YpiK4TFXlsCtI2HeKhoBCiG2fEeyWUUNRRLnYb0EA4t4
	 iJRhAZ+2fbilFLvSZvWg3oTkGmWjrr9LTZYagy4QuIPFP/4aGvKYSyQDph42SoPtxecjQ
	 6OCgbNHjxJma6hJfx8xzfTR8sM3Ii0sqvgERl2faKLhR/Moa/e9uJU6KHCgD7T3UWDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064522;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fxUWrMGLqSnnRy8vDkaiHnyx8dzbe7jUzxMnSowwLCU=;
	b=yiXXfiPMECTXKcjsVp4bptm8vkEb1HGNTK5MceEl+d0aNGMgAdGO78esvcgETDuiduZT
	 XvGhsjsPW/NwbO1qupSUhUB9VfRC4cy5vfMH8CfJiHKSgTHXqgOIDH8OAFa7xrwXv/YKU
	 asCobTRtiQaA83m0L3EDEzObtTy//JgPDSnO9w0K/2QYHVJ8uBHpH7BKRfXC1I8kg9gN0
	 OwnSphVFWJS4XfKqpNVsQrKWoN2SrjtJ0cgkFFiMn6DQAkARR05sqT4xlh5aT5aiQnMZ7
	 WLZQ6K99mVCAK4kHMPe9dveRdU10vXYnwAG6+2Ae5WBzZV7hHV7wA4lLhFjBb1aegbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YrVKoqjT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657E1606A31C
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 18:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YrVKoqjT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EF341F00899
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 18:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796064521;
	bh=fxUWrMGLqSnnRy8vDkaiHnyx8dzbe7jUzxMnSowwLCU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YrVKoqjThAeNZrDD2GFql+KYQjcZXCUIpaMRMAPJ11ou883UFQYj7Ej+N//RtONNz
	 TDIqpN1tgYMrJc0WOE2DLC1u44PZhxrlXSLfJ3Dg8qpHGrDij7sIu+xRDhiy9EWBTe
	 msl+5alWo2mLL43R5pOh5qxIkFa/eZ0ocJl5jl1dZ76Ghznpme7vP459RqAVu+CL0Z
	 ofz99WV73khLnalksN21CaShIrRZvrow0Y+7v92mAkCa3sF5I2SLAwthnPcJYzT8M2
	 wCxtPMrlFMa+rr7pqh40TVmSG9tEdaCCpOZ17zTP/1kac9RyUJT804BX1iFNt+j8Sx
	 97l0x/9+cSIJA==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c26207ee6eso5623979e87.0
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:48:41 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHSEsQb91tcb2JDC1aes4x/eNAdKLRJ/dNB1jmYSqkOG4H4fN3TTkb+0V4d9/iDmOeyDZN3iUHHrw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9/+LghrFDj85mq5gY9FuOWuUTbn3n8OaWnnQEb5DRyThgSU9Sl
	GXLy2eflf8CcZjXmNsOOyX7SIsVijXmmWH6Vtk2JkWbwdmPAm8v+3Hbmv2mQZRyIPGi5WmrA2/B
	GjuGB94qiXAH4Y35/Rl9MkWj5c/vjdZ4=
X-Received: by 2002:a05:6512:b8a:b0:5c3:538c:ba09 with SMTP id
 2adb3069b0e04-5c3538cbf4dmr1657862e87.5.1796064520105; Mon, 30 Nov 2026
 10:48:40 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ffe1dcb7e4c7975e072295af646c69d08f89090d.1796058103.git.mst@redhat.com>
In-Reply-To: <ffe1dcb7e4c7975e072295af646c69d08f89090d.1796058103.git.mst@redhat.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 30 Nov 2026 19:48:25 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0jRD-KAFeH_RSneS9+hbm8K5h9koN7v8wbUG7-34f4f2Q@mail.gmail.com>
X-Gm-Features: Aa3M54r6GHN_dNFaTha4-t_9zpYQ_RWuxaCvQjsKzGyCMLpCtEFyQsFaBtIG-xE
Message-ID: <CAJZ5v0jRD-KAFeH_RSneS9+hbm8K5h9koN7v8wbUG7-34f4f2Q@mail.gmail.com>
Subject: Re: [PATCH] hibernation: clear PG_reported before saving image
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: linux-mm@kvack.org, Andrea Arcangeli <aarcange@redhat.com>, 
	Dan Williams <dan.j.williams@intel.com>, Dave Hansen <dave.hansen@intel.com>, 
	David Hildenbrand <david@redhat.com>, Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>, 
	Luiz Capitulino <lcapitulino@redhat.com>, Matthew Wilcox <willy@infradead.org>, 
	Michal Hocko <mhocko@kernel.org>, Nitesh Narayan Lal <nitesh@redhat.com>, 
	Oscar Salvador <osalvador@suse.de>, Pankaj Gupta <pagupta@redhat.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@suse.cz>, 
	Wei Wang <wei.w.wang@intel.com>, Yang Zhang <yang.zhang.wz@gmail.com>, 
	wei qi <weiqi4@huawei.com>, "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Mel Gorman <mgorman@techsingularity.net>, 
	Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Duyck <alexander.h.duyck@linux.intel.com>, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 6:03=E2=80=AFPM Michael S. Tsirkin <mst@redhat.com>=
 wrote:
>
> Free buddy pages are excluded from the hibernation image, but the struct
> page entries containing their PG_reported flags are saved.  If
> PG_reported is set, then after resume, page reporting will never report
> these pages. But this is wrong: the restore kernel may have written to
> these free pages while loading the image.

Why would that matter?

The image kernel will still regard those pages as free, won't it?

> Clear the flag on save.
>
> Fixes: 36e66c554b5c ("mm: introduce Reported pages")
> Cc: Andrea Arcangeli <aarcange@redhat.com>
> Cc: Dan Williams <dan.j.williams@intel.com>
> Cc: Dave Hansen <dave.hansen@intel.com>
> Cc: David Hildenbrand <david@redhat.com>
> Cc: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
> Cc: Luiz Capitulino <lcapitulino@redhat.com>
> Cc: Matthew Wilcox <willy@infradead.org>
> Cc: Michael S. Tsirkin <mst@redhat.com>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Nitesh Narayan Lal <nitesh@redhat.com>
> Cc: Oscar Salvador <osalvador@suse.de>
> Cc: Pankaj Gupta <pagupta@redhat.com>
> Cc: Paolo Bonzini <pbonzini@redhat.com>
> Cc: Rik van Riel <riel@surriel.com>
> Cc: Vlastimil Babka <vbabka@suse.cz>
> Cc: Wei Wang <wei.w.wang@intel.com>
> Cc: Yang Zhang <yang.zhang.wz@gmail.com>
> Cc: wei qi <weiqi4@huawei.com>
> Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
> ---
>  kernel/power/snapshot.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
> index d5dba0e50b2eb..82775e91f79c5 100644
> --- a/kernel/power/snapshot.c
> +++ b/kernel/power/snapshot.c
> @@ -1274,6 +1274,11 @@ static void mark_free_pages(struct zone *zone)
>                 list_for_each_entry(page, free_list, buddy_list) {
>                         unsigned long i;
>
> +                       /*
> +                        * Free page contents are not preserved across hi=
bernation.
> +                        */
> +                       __ClearPageReported(page);
> +
>                         pfn =3D page_to_pfn(page);
>                         for (i =3D 0; i < (1UL << order); i++) {
>                                 if (!--page_count) {
> --
> MST
>
