using SpacefarerService as service from '../../srv/services';
annotate service.Spacefarers with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'ID',
                Value : ID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'First Name',
                Value : firstName,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Last Name',
                Value : lastName,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Origin}',
                Value : origin,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : '{i18n>GeneralInformation}',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.CollectionFacet',
            Label : '{i18n>JobInfo}',
            ID : 'i18nOverview',
            Facets : [
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Traveller Data',
                    ID : 'TravellerData',
                    Target : '@UI.FieldGroup#TravellerData',
                },
            ],
        },
        {
            $Type : 'UI.CollectionFacet',
            Label : 'Travelling data',
            ID : 'Travellingdata',
            Facets : [
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Overview',
                    ID : 'Overview',
                    Target : '@UI.FieldGroup#Overview',
                },
            ],
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : '{i18n>FirstName}',
            Value : firstName,
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>LastName}',
            Value : lastName,
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Stardust}',
            Value : stardust,
        },
        {
            $Type : 'UI.DataField',
            Value : suit_color,
            Label : '{i18n>Suit color}',
        },
    ],
    UI.SelectionFields : [
        firstName,
        lastName,
        stardust,
        suit_color,
    ],
    UI.HeaderInfo : {
        Title : {
            $Type : 'UI.DataField',
            Value : firstName,
        },
        TypeName : '',
        TypeNamePlural : '',
        TypeImageUrl : 'sap-icon://account',
    },
    UI.FieldGroup #TravellerData : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : position_ID,
                Label : '{i18n>Position}',
            },
            {
                $Type : 'UI.DataField',
                Value : department_ID,
                Label : '{i18n>Department}',
            },
        ],
    },
    UI.FieldGroup #Overview : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : nav_skill,
                Label : '{i18n>NavigationSkill}',
            },
            {
                $Type : 'UI.DataField',
                Value : stardust,
            },
            {
                $Type : 'UI.DataField',
                Value : suit_color,
            },
        ],
    },
    UI.SelectionPresentationVariant #tableView : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : 'Table View',
    },
    UI.LineItem #tableView : [
    ],
    UI.SelectionPresentationVariant #tableView1 : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem#tableView',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : 'Table View 1',
    },
    UI.LineItem #tableView1 : [
    ],
    UI.SelectionPresentationVariant #tableView2 : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem#tableView1',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : 'Table View 2',
    },
);

annotate service.Spacefarers with {
    position @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Position',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : position_ID,
                    ValueListProperty : 'ID',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'title',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'employee_ID',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'department_ID',
                },
            ],
        },
        Common.Text : position.title,
        )
};

annotate service.Spacefarers with {
    department @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Departments',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : department_ID,
                    ValueListProperty : 'ID',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'name',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'location',
                },
            ],
        },
        Common.Text : department.name,
        )
};

annotate service.Spacefarers with {
    lastName @(
        Common.Label : '{i18n>LastName}',
        )
};

annotate service.Spacefarers with {
    firstName @(
        Common.Label : '{i18n>FirstName}',
        )
};

annotate service.Spacefarers with {
    stardust @(
        Common.Label : '{i18n>Stardust}',
        )
};

annotate service.Spacefarers with {
    suit_color @(
        Common.Label : '{i18n>Suit color}',
        UI.MultiLineText : true,
    )
};

