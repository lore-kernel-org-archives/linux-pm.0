Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796072110;
	b=vhUN3kPpERizdPMGKsZnuQj0dCciHKqH8tCYD1HlarUfopK0NkvXloT9Jq37N0Ww51pg
	 CJWUTUc0KdiK8qAR0haG2XAV61cvn0F2+iRg4YdG7HG89u3kI4m2VwrfL6SVCfRpG9I7o
	 Aom631vexz13Jjv3xVHVzvANWx3EmpIXr4fA8JtAJELEoVPjVNjmp0jAIV+QjQjbwCETg
	 9fCbZc3++R+r+OiJ5EL2VTCoauaMf0QtHmrU4J0vhecGSdQ/QeHi1QS9N0k1SglZqn8fr
	 IltozWfSnzz14i+tJFS+fPTHr03r5D9caVa0Y4Soyd3PfJ7ghORkAmfDmzkYbyR6Gog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072110;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=KQvPrbvq2iYtf9D/7eS3ndT7yXakEES4mPXnrhB4mCk=;
	b=XaI3qxhiXivpBYIdGBew50pd4abAb9ZDceNCRMAAtBMA1M5Tl5+YHiMyLp+LmAYwNDW/
	 LEgu/j+Dyq+/cxLbjrtml84xELRc/Jr1DcHYjiudhLAitMw9Rb0GvaF/fV2ILZFjQIZ8B
	 l4hrh0nTZLQt3Ko4fPuXJIECVB7xjClOgkiSwEuOVoXgJxQGcP+S1QpuzoG9YU8y+Hc3y
	 52RC9slM95MXohDBzw0MSzyzpPzvYILztKJSnZvw94XCWF7293grgxB/A5r1NzqtK0VpW
	 scV+M3LlrPaS5Wsm3F3UhwXcU6I1E6IVm2Y6wUX1OZ+cp2XsBWtflht+v2TqUobIoxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Cu0ZEVVi;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="OmE0/xlt";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06B8606A320
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 20:55:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B06B8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Cu0ZEVVi;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OmE0/xlt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796072109;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KQvPrbvq2iYtf9D/7eS3ndT7yXakEES4mPXnrhB4mCk=;
	b=Cu0ZEVViuD5AWBZIt0Dj0cHmbOqO0fPrN5iDt24dCL5/AUx5RJiN+rrVZG0EZ/8Il0VIuI
	/6YfYcfc80jxidOdqcRrsWBHm7O1fqSo3uO/McBDW4zoC6BT0Gtmlld43RXpKT+8Qamkry
	DEivRC8vasE8S9+YcM7D/zRAB3KJU/A=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-374-usV2M5AgMzWY8gHjiixw9Q-1; Mon, 30 Nov 2026 20:55:04 +0000
X-MC-Unique: usV2M5AgMzWY8gHjiixw9Q-1
X-Mimecast-MFC-AGG-ID: usV2M5AgMzWY8gHjiixw9Q_1796072103
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e1d839ddaso6171270f8f.3
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 12:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796072103; x=1796676903; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KQvPrbvq2iYtf9D/7eS3ndT7yXakEES4mPXnrhB4mCk=;
        b=OmE0/xlt2gCcSaylNMyUAFt5RQjV287GfdRJs44Q63nCaLBoovgwyrz+pNHLZv+SyX
         OKbRXKBIIUy9RkUBz29HzzMdwFZ397KSI6qMeRTdINS3qygerc1VVGbx+OuCOOy0YWYt
         t3VtOzLJ8H8//862tnPfTEfxWwMfQxeh0H+/shG/8Hcd5jjHNV+XWIXt5bgHzuvX/t+0
         Fms3+Sv+tPJdJs+rCbJKpq3Bd+QQ433gEdvl3XoEGq9Fp5FvyfHkCB5sRqqSGuuRUPoO
         fLmGSn/5TcPOzz393DiL0N5A8pWxfQ6iQM7wntnPa5Qhx4SDtWt9AIy9m3q1SHgKKJoM
         8aSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796072103; x=1796676903;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KQvPrbvq2iYtf9D/7eS3ndT7yXakEES4mPXnrhB4mCk=;
        b=OOqvURNQ5051kZvuyijm0KYqoxDkEFiVT3WKavDAL/enEBVWqZXs9pEIKIoo15ZQMk
         dbzHzGAt7Wdw9DcYa6eV9Gw9SWxfhFXjqxPBmgtQJIwCzPUmCk5xMXnE8dfQ5f2hjG0c
         LwbMvV3peebGj1dVCrBwV/E55vF1/pEY0+RJ+JLe7WGwtC5tmCBbt+YobmHsTEhyACDM
         r7ioGh1I9klnshFBgHfuVkS3JC+HT4giKphAXuHp0rN2w/773L/jyfx2TkPXZGmieuCG
         bCoHjHsAxKEkALp8FvufPJ/VhntkmsG8XzrWRFcDAjrm79cPIOWJpkX4K0apT4E7pGPQ
         fh1w==
X-Forwarded-Encrypted: i=1; AL+hErG5L8Ran9YE+vfJb5SGhxCi+aMMsH5fnYvP4LRU8rzRAdc6PqQvIh0NJmq6zO3KU3wOKkzNx3f3XA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+bhm986UnJYX/wNcwo4RAkSucQldA0HEaziOELJkIf2M/19xv/
	4SjsWO3E/UIusYyzSu85bk5zdJXdCT0uUk6xlEdrOeTvwdZf0hNrzU+3RxofinGGr9usNtbPjGr
	+wpS7gLWymRpNTawrQdm1vY+hiD2BZY60fJO5xLoFQwBezEdvmIBws2ns5nwT
X-Gm-Gg: AZFdTZf199DvA/1PXV/q7dDOnmAvrRjZDK6Dsn8z22HGqrhCKAYG5fvqkBg3IMBi8EC
	uFu9NhHrir6ts3g32r/Ud+gn6mGaT5iISISjoliP3QxEbsYqclvL6zdFxJ1FNxgnOvKtReJ9q3/
	RkTwiziIgj9uwA9cAzA1IAtMuQbO4ByMZmZpngvfzpVxVQITDbi7T4PdHQNj53EjMiUdQjY8mDE
	i+5VbSkCXlj1lP65wmr/HK3r0Pnk+Aq1o1szYKrsq2VGohZ9YyuwudseFCQIgmKGNZtX6y6XtPC
	UWfo7xt22JfbXJCsw6WaZM4VSycgBkyXgtuTRj7sWZtppCxjNL0wqatsARrMfbqnlHbbSEsKKpl
	h030DwmphzPMyd00XOiOp7ySATsB1wD1bZ4wTc8SQZQA=
X-Received: by 2002:a05:6000:989:b0:4a8:2fb7:e610 with SMTP id ffacd0b85a97d-4abaab6344bmr68163565f8f.2.1796072102606;
        Mon, 30 Nov 2026 12:55:02 -0800 (PST)
X-Received: by 2002:a05:6000:989:b0:4a8:2fb7:e610 with SMTP id ffacd0b85a97d-4abaab6344bmr68163525f8f.2.1796072102024;
        Mon, 30 Nov 2026 12:55:02 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f1b2sm62000803f8f.25.2026.11.30.12.54.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:55:01 -0800 (PST)
Date: Mon, 30 Nov 2026 15:54:57 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: linux-mm@kvack.org, Andrea Arcangeli <aarcange@redhat.com>,
	Dan Williams <dan.j.williams@intel.com>,
	Dave Hansen <dave.hansen@intel.com>,
	David Hildenbrand <david@redhat.com>,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
	Luiz Capitulino <lcapitulino@redhat.com>,
	Matthew Wilcox <willy@infradead.org>,
	Michal Hocko <mhocko@kernel.org>,
	Nitesh Narayan Lal <nitesh@redhat.com>,
	Oscar Salvador <osalvador@suse.de>,
	Pankaj Gupta <pagupta@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@suse.cz>,
	Wei Wang <wei.w.wang@intel.com>,
	Yang Zhang <yang.zhang.wz@gmail.com>, wei qi <weiqi4@huawei.com>,
	Len Brown <lenb@kernel.org>, Pavel Machek <pavel@kernel.org>,
	Mel Gorman <mgorman@techsingularity.net>,
	Andrew Morton <akpm@linux-foundation.org>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH] hibernation: clear PG_reported before saving image
Message-ID: <20261130155348-mutt-send-email-mst@kernel.org>
References: <ffe1dcb7e4c7975e072295af646c69d08f89090d.1796058103.git.mst@redhat.com>
 <CAJZ5v0jRD-KAFeH_RSneS9+hbm8K5h9koN7v8wbUG7-34f4f2Q@mail.gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAJZ5v0jRD-KAFeH_RSneS9+hbm8K5h9koN7v8wbUG7-34f4f2Q@mail.gmail.com>

On Mon, Nov 30, 2026 at 07:48:25PM +0100, Rafael J. Wysocki (Intel) wrote:
> On Mon, Nov 30, 2026 at 6:03 PM Michael S. Tsirkin <mst@redhat.com> wrote:
> >
> > Free buddy pages are excluded from the hibernation image, but the struct
> > page entries containing their PG_reported flags are saved.  If
> > PG_reported is set, then after resume, page reporting will never report
> > these pages. But this is wrong: the restore kernel may have written to
> > these free pages while loading the image.
> 
> Why would that matter?
> 
> The image kernel will still regard those pages as free, won't it?

Well there's presumably a point to reporting right?  Specifically, I'm
using it to free up host memory.  Currently, the host will not free this
memory, and it could.


> > Clear the flag on save.
> >
> > Fixes: 36e66c554b5c ("mm: introduce Reported pages")
> > Cc: Andrea Arcangeli <aarcange@redhat.com>
> > Cc: Dan Williams <dan.j.williams@intel.com>
> > Cc: Dave Hansen <dave.hansen@intel.com>
> > Cc: David Hildenbrand <david@redhat.com>
> > Cc: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
> > Cc: Luiz Capitulino <lcapitulino@redhat.com>
> > Cc: Matthew Wilcox <willy@infradead.org>
> > Cc: Michael S. Tsirkin <mst@redhat.com>
> > Cc: Michal Hocko <mhocko@kernel.org>
> > Cc: Nitesh Narayan Lal <nitesh@redhat.com>
> > Cc: Oscar Salvador <osalvador@suse.de>
> > Cc: Pankaj Gupta <pagupta@redhat.com>
> > Cc: Paolo Bonzini <pbonzini@redhat.com>
> > Cc: Rik van Riel <riel@surriel.com>
> > Cc: Vlastimil Babka <vbabka@suse.cz>
> > Cc: Wei Wang <wei.w.wang@intel.com>
> > Cc: Yang Zhang <yang.zhang.wz@gmail.com>
> > Cc: wei qi <weiqi4@huawei.com>
> > Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
> > ---
> >  kernel/power/snapshot.c | 5 +++++
> >  1 file changed, 5 insertions(+)
> >
> > diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
> > index d5dba0e50b2eb..82775e91f79c5 100644
> > --- a/kernel/power/snapshot.c
> > +++ b/kernel/power/snapshot.c
> > @@ -1274,6 +1274,11 @@ static void mark_free_pages(struct zone *zone)
> >                 list_for_each_entry(page, free_list, buddy_list) {
> >                         unsigned long i;
> >
> > +                       /*
> > +                        * Free page contents are not preserved across hibernation.
> > +                        */
> > +                       __ClearPageReported(page);
> > +
> >                         pfn = page_to_pfn(page);
> >                         for (i = 0; i < (1UL << order); i++) {
> >                                 if (!--page_count) {
> > --
> > MST
> >
